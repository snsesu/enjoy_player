import 'package:enjoy_player/core/diagnostics/startup_trace.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// These tests exist because the startup trace is a diagnostic that must never
/// be able to break startup: a missing host, a throwing host, and a whole
/// platform without the channel all have to be inert.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel(kStartupTraceChannel);
  late List<MethodCall> calls;

  setUp(() {
    StartupTrace.debugReset();
    calls = <MethodCall>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall call) async {
      calls.add(call);
      return null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    StartupTrace.debugReset();
  });

  test('is available on Android', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    expect(StartupTrace.isAvailable, isTrue);
    debugDefaultTargetPlatformOverride = null;
  });

  test('sends the milestone line to the diagnostics channel', () async {
    StartupTrace.mark('dart:test milestone');
    await Future<void>.delayed(Duration.zero);

    expect(calls, hasLength(1));
    expect(calls.single.method, 'trace');
    expect(calls.single.arguments, <String, Object?>{
      'line': 'dart:test milestone',
    });
  });

  test('a missing host disables tracing instead of throwing', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);

    expect(() => StartupTrace.mark('first'), returnsNormally);
    await Future<void>.delayed(Duration.zero);

    expect(() => StartupTrace.mark('second'), returnsNormally);
    await Future<void>.delayed(Duration.zero);

    expect(StartupTrace.isAvailable, isFalse);
  });

  test('a throwing host never surfaces an error to the caller', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall call) async {
      throw PlatformException(code: 'host-failed');
    });

    expect(() => StartupTrace.mark('boom'), returnsNormally);
    await Future<void>.delayed(Duration.zero);
    expect(() => StartupTrace.mark('after boom'), returnsNormally);
  });
}
