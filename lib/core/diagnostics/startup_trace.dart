/// Startup milestones mirrored to the native diagnostic trace file.
///
/// On the affected device the release build stops before the first Flutter
/// frame, and neither `logcat` (restricted to the calling UID) nor the app's
/// internal log directory is readable there. The only readable channel is
/// `Android/media/<package>/startup-trace.txt`, written by `StartupTrace.kt`,
/// so every Dart milestone that matters for the first frame is reported there
/// too.
///
/// The channel is optional by design: on any platform without this Android
/// host — or against an older installed build — calls fail silently and
/// startup continues unchanged.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Channel name implemented by `MainActivity` (`DIAGNOSTICS_CHANNEL` in Kotlin).
const String kStartupTraceChannel = 'ai.enjoy.player/diagnostics';

/// Best-effort, fire-and-forget startup milestones.
///
/// A diagnostic write must never delay, throw into, or alter startup: every
/// call site is safe even when no host answers.
class StartupTrace {
  StartupTrace._();

  static const MethodChannel _channel = MethodChannel(kStartupTraceChannel);

  static bool _disabled = false;

  static bool get _android =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// True when [mark] will attempt to reach the Android host.
  static bool get isAvailable => _android && !_disabled;

  /// Appends [line] to the native trace file. Never throws, never awaited.
  static void mark(String line) {
    if (!_android || _disabled) return;
    try {
      unawaited(
        _channel
            .invokeMethod<void>('trace', <String, Object?>{'line': line}).then<void>(
          (_) {},
          onError: (Object error, StackTrace _) {
            // No host answered (an older installed build, or a non-Android
            // embedding): stop paying for a channel round-trip on every later
            // milestone.
            if (error is MissingPluginException) _disabled = true;
          },
        ),
      );
    } on Object {
      // A permanently unavailable host must not cost one channel call per
      // milestone after the first failure.
      _disabled = true;
    }
  }

  @visibleForTesting
  static void debugReset() {
    _disabled = false;
  }
}
