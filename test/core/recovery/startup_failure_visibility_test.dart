/// Regression tests for the app-wide "white screen" class of failures.
///
/// A startup failure must never leave the user with a blank window: both the
/// error branch of [EnjoyApp] and the release [ErrorWidget] surface have to be
/// readable even when they are built without the localization/theme context a
/// normal in-app screen has.
library;

import 'dart:io';

import 'package:drift/native.dart';
import 'package:enjoy_player/app.dart';
import 'package:enjoy_player/core/application/app_preferences_provider.dart';
import 'package:enjoy_player/core/recovery/startup_failure_surface.dart';
import 'package:enjoy_player/core/recovery/widget_error_surface.dart';
import 'package:enjoy_player/core/theme/enjoy_tokens.dart';
import 'package:enjoy_player/data/db/app_database.dart';
import 'package:enjoy_player/data/db/app_database_provider.dart';
import 'package:enjoy_player/features/auth/application/auth_controller.dart';
import 'package:enjoy_player/features/auth/domain/auth_state.dart';
import 'package:enjoy_player/features/discover/application/discover_providers.dart';
import 'package:enjoy_player/features/discover/domain/discover_channel.dart';
import 'package:enjoy_player/features/library/application/library_media_provider.dart';
import 'package:enjoy_player/features/library/domain/media.dart';
import 'package:enjoy_player/features/player/application/player_engine_test_double_provider.dart';
import 'package:enjoy_player/features/sync/application/sync_providers.dart';
import 'package:enjoy_player/features/update/application/update_controller.dart';
import 'package:enjoy_player/features/update/domain/update_types.dart';
import 'package:enjoy_player/main.dart' show runBootstrapGuarded;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import '../../support/fake_player_engine.dart';
import '../../support/test_path_provider.dart';

ThemeData _testTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF7B61FF),
    brightness: Brightness.dark,
  );
  return ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    brightness: Brightness.dark,
    extensions: [EnjoyThemeTokens.build(scheme)],
  );
}

class _SignedOutAuthCtrl extends AuthCtrl {
  @override
  Future<AuthState> build() async => const AuthSignedOut();
}

/// A preferences failure that is *not* a database failure, so [EnjoyApp] takes
/// its generic error branch rather than [RecoverySurface].
class _NonDbFailingPrefsCtrl extends AppPreferencesCtrl {
  @override
  Future<AppPreferencesState> build() async {
    throw Exception('secure storage unavailable');
  }
}

class _NoopUpdateCtrl extends UpdateCtrl {
  @override
  UpdateCheckResult? build() => null;

  @override
  Future<void> bootstrap() async {}
}

/// Throws during build, i.e. exactly where a release [ErrorWidget] appears.
class _ThrowingRoot extends StatelessWidget {
  const _ThrowingRoot();

  @override
  Widget build(BuildContext context) {
    throw StateError('widget tree blew up');
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('EnjoyApp shows the generic error text (not a blank window) when '
      'preferences fail with a non-database error', (tester) async {
    FlutterSecureStorage.setMockInitialValues({});
    PackageInfo.setMockInitialValues(
      appName: 'Enjoy Player',
      packageName: 'com.enjoy.player.test',
      version: '0.3.1',
      buildNumber: '2',
      buildSignature: 'test',
    );

    final root = Directory.systemTemp.createTempSync('enjoy_startup_error');
    PathProviderPlatform.instance = TestPathProvider(root.path);

    final db = AppDatabase(executor: NativeDatabase.memory());
    final fakeEngine = FakePlayerEngine();

    tester.view.physicalSize = const Size(1200, 1800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          deviceGlobalAppDatabaseProvider.overrideWithValue(db),
          appDatabaseProvider.overrideWithValue(db),
          authCtrlProvider.overrideWith(_SignedOutAuthCtrl.new),
          appPreferencesCtrlProvider.overrideWith(_NonDbFailingPrefsCtrl.new),
          updateCtrlProvider.overrideWith(_NoopUpdateCtrl.new),
          playerEngineTestDoubleProvider.overrideWithValue(fakeEngine),
          syncEnqueueProvider.overrideWithValue((_, _, _) async {}),
          libraryHomeRecentsProvider.overrideWith(
            (ref) => Stream<List<Media>>.value(const []),
          ),
          discoverSubscriptionsProvider.overrideWith(
            (ref) => Stream<List<DiscoverChannel>>.value(const []),
          ),
        ],
        child: const EnjoyApp(themeBuilder: _testTheme),
      ),
    );
    for (var i = 0; i < 6; i++) {
      await tester.pump();
    }

    expect(
      find.text('Something went wrong. Please try again.'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await fakeEngine.dispose();
    await db.close();
    if (root.existsSync()) root.deleteSync(recursive: true);
  });

  testWidgets('release ErrorWidget builder renders readable text even above '
      'MaterialApp, where no Localizations/MediaQuery exist', (tester) async {
    final previousBuilder = ErrorWidget.builder;
    installReleaseWidgetErrorBuilder();
    addTearDown(() => ErrorWidget.builder = previousBuilder);

    await tester.pumpWidget(const _ThrowingRoot());
    await tester.pump();

    // The framework error is expected and reported; what must not happen is
    // an unreadable, blank surface.
    expect(find.textContaining('widget tree blew up'), findsWidgets);

    tester.takeException();
  });

  group('runBootstrapGuarded', () {
    test(
      'mounts a readable surface instead of leaving the window blank',
      () async {
        final mounted = <Widget>[];
        await runBootstrapGuarded(
          bootstrap: (_) async =>
              throw StateError('libmpv.so could not be loaded'),
          runAppImpl: mounted.add,
          waitForFrame: () async {},
        );

        expect(mounted, hasLength(2));
        expect(mounted.first, isA<StartupProgressSurface>());
        expect(mounted.last, isA<StartupFailureSurface>());
        expect(
          (mounted.last as StartupFailureSurface).message,
          contains('libmpv.so could not be loaded'),
        );
      },
    );

    test('mounts the progress frame before any startup work runs, so a startup '
        'step that never completes still shows a frame', () async {
      final mounted = <Widget>[];
      await runBootstrapGuarded(
        bootstrap: (report) async {
          // Startup work has begun and the window is already painted: this is
          // the property that turns a hung bootstrap into a visible panel
          // instead of an unexplained white window.
          expect(mounted, hasLength(1));
          expect(mounted.single, isA<StartupProgressSurface>());
          report('initialising the media engine');
          expect(
            (mounted.single as StartupProgressSurface).step.value,
            'initialising the media engine',
          );
          return const SizedBox.shrink();
        },
        runAppImpl: mounted.add,
        waitForFrame: () async {},
      );

      expect(mounted, hasLength(2));
      expect(mounted.last, isA<SizedBox>());
      expect(mounted.whereType<StartupFailureSurface>(), isEmpty);
    });

    test(
      'no startup work runs before the first frame has been awaited',
      () async {
        final events = <String>[];
        await runBootstrapGuarded(
          bootstrap: (report) async {
            events.add('bootstrap');
            return const SizedBox.shrink();
          },
          runAppImpl: (widget) => events.add(
            widget is StartupProgressSurface ? 'mount:progress' : 'mount:root',
          ),
          waitForFrame: () async {
            events.add('first-frame');
          },
        );

        // The order is the guarantee: work may only begin once a frame exists,
        // and the real root may only be mounted after the work finished.
        expect(events, [
          'mount:progress',
          'first-frame',
          'bootstrap',
          'mount:root',
        ]);
      },
    );

    testWidgets(
      'StartupFailureSurface paints without Theme/MediaQuery/Directionality',
      (tester) async {
        await tester.pumpWidget(
          const StartupFailureSurface(
            title: 'Enjoy Player could not start',
            message: 'StateError: libmpv.so could not be loaded',
          ),
        );

        expect(find.text('Enjoy Player could not start'), findsOneWidget);
        expect(find.textContaining('libmpv.so'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'StartupProgressSurface paints without ancestors and follows the step',
      (tester) async {
        final step = ValueNotifier<String>('attaching the diagnostic log');
        addTearDown(step.dispose);

        await tester.pumpWidget(StartupProgressSurface(step: step));

        expect(find.text('Enjoy Player'), findsOneWidget);
        expect(
          find.textContaining('attaching the diagnostic log'),
          findsOneWidget,
        );

        step.value = 'building the interface';
        await tester.pump();
        expect(find.textContaining('building the interface'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
