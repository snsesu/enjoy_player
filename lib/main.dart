import 'dart:async';
import 'dart:ui';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter/foundation.dart'
    show
        defaultTargetPlatform,
        kDebugMode,
        kProfileMode,
        TargetPlatform,
        ValueNotifier,
        visibleForTesting;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logging/logging.dart';
import 'package:media_kit/media_kit.dart';
import 'package:window_manager/window_manager.dart';

import 'app.dart';
import 'core/network/proxy/proxy_http_overrides.dart';
import 'core/network/proxy/proxy_providers.dart';
import 'core/platform/device_form_factor.dart';
import 'core/platform/espeak_android_provisioner.dart';
import 'core/diagnostics/startup_trace.dart';
import 'core/recovery/widget_error_surface.dart';
import 'core/recovery/startup_failure_surface.dart';
import 'core/logging/log.dart';
import 'core/logging/setup_logging.dart';
import 'core/platform/linux_url_scheme_handler.dart';
import 'core/webview/platform_webview_environment.dart';

Future<void> main() async {
  // First statement in Dart: proves the isolate started, which is the one fact
  // logcat cannot provide on the affected device.
  StartupTrace.mark('dart:main entered');
  await runZonedGuarded<Future<void>>(
    () => runBootstrapGuarded(bootstrap: _buildRoot, runAppImpl: runApp),
    _onZoneError,
  );
}

/// Mounts a first frame *before* doing any startup work, then swaps in the real
/// root widget once [bootstrap] has produced it.
///
/// Two failure modes used to end in the same silent, permanent white window:
///
/// 1. a throw before `runApp` (a native library that will not load, a platform
///    channel that fails, ...) skipped `runApp` entirely;
/// 2. an `await` before `runApp` that never completes (a platform channel that
///    never answers) skipped `runApp` without throwing anything at all.
///
/// Mounting [StartupProgressSurface] first, with no dependency on a binding,
/// theme, localizations or any plugin, makes the app's state observable in both
/// cases: the user sees a readable panel naming the step startup reached, and a
/// throw is replaced by [StartupFailureSurface] with the message.
///
/// [waitForFrame] is injectable because `endOfFrame` only completes when the
/// test harness pumps a frame.
@visibleForTesting
Future<void> runBootstrapGuarded({
  required Future<Widget> Function(void Function(String step) report) bootstrap,
  required void Function(Widget) runAppImpl,
  Future<void> Function()? waitForFrame,
}) async {
  // Installed *before* the first mount on purpose: if the progress surface
  // itself failed to build, release builds would otherwise fall back to the
  // default `ErrorWidget` (an unlabelled grey box) — the same "window with no
  // explanation" this whole change exists to remove.
  WidgetsFlutterBinding.ensureInitialized();
  StartupTrace.mark('dart:binding ready');
  if (!kDebugMode) {
    installReleaseWidgetErrorBuilder();
  }
  _installFrameworkErrorHandlers();

  final step = ValueNotifier<String>('starting');
  try {
    runAppImpl(StartupProgressSurface(step: step));
    StartupTrace.mark('dart:startup surface mounted');
  } on Object catch (error, stack) {
    // Nothing can be rendered without a working root; at least leave a record.
    _bootstrapLog.severe('could not mount the startup frame', error, stack);
    rethrow;
  }
  await (waitForFrame ?? _awaitFirstFrame)();
  StartupTrace.mark('dart:startup frame awaited');

  try {
    final root = await bootstrap((next) {
      step.value = next;
      StartupTrace.mark('dart:step $next');
    });
    StartupTrace.mark('dart:bootstrap returned the root widget');
    runAppImpl(root);
    StartupTrace.mark('dart:root mounted');
  } on Object catch (error, stack) {
    StartupTrace.mark('dart:bootstrap failed: $error');
    _bootstrapLog.severe(
      'bootstrap failed before the first frame',
      error,
      stack,
    );
    runAppImpl(
      StartupFailureSurface(
        title: 'Enjoy Player could not start',
        message: error.toString(),
        hint: 'Take a screenshot of this screen before restarting the app.',
      ),
    );
  }
}

/// Waits for the progress frame to be handed to the engine, bounded so a
/// compositor that never produces a frame cannot stall startup forever.
///
/// Safe to use [WidgetsBinding.instance] directly: [runBootstrapGuarded] calls
/// `ensureInitialized()` before mounting anything.
Future<void> _awaitFirstFrame() {
  return WidgetsBinding.instance.endOfFrame.timeout(
    const Duration(milliseconds: 800),
    onTimeout: () {},
  );
}

final Logger _bootstrapLog = logNamed('bootstrap');

/// Everything that must happen before the app's own widget tree can build.
///
/// Returns the root widget instead of mounting it, so [runBootstrapGuarded] can
/// keep the progress frame on screen and report the step that is running.
Future<Widget> _buildRoot(void Function(String step) report) async {
  report('applying screen orientation');
  await _applyDeviceOrientationPolicy();
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  GoogleFonts.config.allowRuntimeFetching = false;
  report('attaching the diagnostic log');
  await setupAppLogging();
  final proxyCoordinator = installSystemProxyOverrides();
  if (defaultTargetPlatform == TargetPlatform.windows) {
    unawaited(ensureWindowsWebViewEnvironment());
  }
  if (defaultTargetPlatform == TargetPlatform.linux) {
    unawaited(ensureLinuxWebViewEnvironment());
  }
  if (defaultTargetPlatform == TargetPlatform.android) {
    unawaited(_provisionAndroidEspeak());
  }
  // The framework error handlers are installed once by runBootstrapGuarded(),
  // before the first mount. Re-installing them here only re-assigned the same
  // two handlers, which made the call sites look load-bearing when they were
  // not.
  if (defaultTargetPlatform == TargetPlatform.linux) {
    unawaited(ensureEnjoyplayerSchemeHandler());
  }
  // Playback is the only consumer of media_kit, and players initialize it
  // lazily anyway. Letting a native `libmpv` load failure escape here aborted
  // startup *before* `runApp`, which left the user staring at a white window
  // with no explanation; log it and let the app boot so the failure is
  // reachable (and visible) in the player surface instead.
  report('initialising the media engine');
  // `report` only schedules a rebuild; without yielding, the synchronous
  // `dlopen` below would run before that rebuild, and a hang here would be
  // displayed as the *previous* step — destroying the diagnostic value of the
  // panel precisely for the step most likely to hang.
  await Future<void>.delayed(Duration.zero);
  try {
    MediaKit.ensureInitialized();
  } on Object catch (e, st) {
    _bootstrapLog.severe(
      'media_kit initialization failed; playback will be unavailable',
      e,
      st,
    );
  }

  if (defaultTargetPlatform == TargetPlatform.windows ||
      defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.linux) {
    unawaited(_configureDesktopWindow());
  }

  report('building the interface');
  final root = ProviderScope(
    overrides: [
      systemProxyCoordinatorProvider.overrideWithValue(proxyCoordinator),
    ],
    child: const EnjoyApp(),
  );
  if (defaultTargetPlatform == TargetPlatform.windows &&
      (kDebugMode || kProfileMode)) {
    return ExcludeSemantics(child: root);
  }
  return root;
}

Future<void> _configureDesktopWindow() async {
  try {
    await windowManager.ensureInitialized();
    await windowManager.setMinimumSize(const Size(880, 560));
    await windowManager.waitUntilReadyToShow(const WindowOptions(), () async {
      await windowManager.show();
      await windowManager.focus();
    });
  } on Object catch (e, st) {
    _bootstrapLog.warning('desktop window setup failed', e, st);
  }
}

/// eSpeak-NG provisioning runs off the startup critical path; alignment
/// stays fail-closed (`spokenReferenceUnavailable`) until the provisioner
/// pins the resolved paths.
Future<void> _provisionAndroidEspeak() async {
  try {
    await ensureAndroidEspeakRuntime();
  } on Object catch (e, st) {
    _bootstrapLog.warning('eSpeak provisioning failed', e, st);
  }
}

/// Phone: portrait lock. Tablet: all orientations. Desktop: no-op.
///
/// Uses the view's [Display] shortest side (not window [FlutterView.physicalSize])
/// so a zero/letterboxed window cannot misclassify a tablet as a phone.
/// When metrics are not ready yet, defers via [onMetricsChanged] instead of
/// guessing phone — a wrong portrait lock pillarboxes tablets in landscape.
///
/// Failures are logged and must not block [runApp].
Future<void> _applyDeviceOrientationPolicy() async {
  try {
    if (await _tryApplyDeviceOrientationPolicy()) return;

    _bootstrapLog.warning(
      'orientation policy: no usable display size yet; '
      'deferring until metrics are available',
    );

    final dispatcher = PlatformDispatcher.instance;
    final previous = dispatcher.onMetricsChanged;
    dispatcher.onMetricsChanged = () {
      previous?.call();
      unawaited(_applyDeferredOrientationPolicy(previous));
    };
  } on Object catch (e, st) {
    _bootstrapLog.warning('orientation policy failed', e, st);
  }
}

/// Returns `true` when a form factor was resolved and orientations applied
/// (or desktop no-op). Returns `false` when mobile metrics are still unknown.
Future<bool> _tryApplyDeviceOrientationPolicy() async {
  final views = WidgetsBinding.instance.platformDispatcher.views;
  if (views.isEmpty) return false;

  final shortest = logicalShortestSideFromView(views.first);
  final formFactor = resolveDeviceFormFactor(
    platform: defaultTargetPlatform,
    shortestSideLogical: shortest,
  );
  if (formFactor == null) return false;

  // Bounded: this is the only platform-channel call on the pre-`runApp` path.
  // A channel that never answers used to stall startup forever with no
  // exception and no frame (a permanently white window).
  await applyPreferredOrientationsForFormFactor(
    formFactor,
  ).timeout(const Duration(seconds: 5));
  return true;
}

Future<void> _applyDeferredOrientationPolicy(
  void Function()? previousMetricsChanged,
) async {
  final dispatcher = PlatformDispatcher.instance;
  try {
    if (await _tryApplyDeviceOrientationPolicy()) {
      dispatcher.onMetricsChanged = previousMetricsChanged;
    }
  } on Object catch (e, st) {
    dispatcher.onMetricsChanged = previousMetricsChanged;
    _bootstrapLog.warning('orientation policy failed', e, st);
  }
}

void _installFrameworkErrorHandlers() {
  FlutterError.onError = (FlutterErrorDetails details) {
    StartupTrace.mark('dart:FlutterError: ${details.exceptionAsString()}');
    _bootstrapLog.severe(
      'FlutterError: ${details.exceptionAsString()}',
      details.exception,
      details.stack,
    );
    FlutterError.presentError(details);
  };
  PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
    StartupTrace.mark('dart:PlatformDispatcher error: $error');
    _bootstrapLog.severe('PlatformDispatcher error', error, stack);
    return true;
  };
}

void _onZoneError(Object error, StackTrace stack) {
  StartupTrace.mark('dart:uncaught zone error: $error');
  _bootstrapLog.severe('Uncaught zone error', error, stack);
}
