package ai.enjoy.player

import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        // Recorded before super.onCreate() on purpose: the three native markers
        // plus the Dart markers make a release startup observable on-device
        // (Activity created -> engine configured -> first frame -> Dart main).
        // See StartupTrace for why the trace cannot live in logcat.
        StartupTrace.beginRun(this)
        StartupTrace.mark(this, "android:onCreate")
        super.onCreate(savedInstanceState)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        StartupTrace.mark(this, "android:configureFlutterEngine")
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            ESPEAK_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "getNativeLibraryDir" ->
                    result.success(applicationInfo.nativeLibraryDir)
                else -> result.notImplemented()
            }
        }
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            DIAGNOSTICS_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "trace" -> {
                    StartupTrace.mark(this, call.argument<String>("line") ?: "(empty)")
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    /**
     * Called by the embedding when the first Flutter frame has been rendered.
     * This is the decisive native proof that the engine is drawing; without it
     * the app only ever shows the Activity's window background.
     */
    override fun onFlutterUiDisplayed() {
        StartupTrace.mark(this, "android:firstFrameDisplayed")
        super.onFlutterUiDisplayed()
    }

    override fun onDestroy() {
        StartupTrace.mark(this, "android:onDestroy")
        super.onDestroy()
    }

    private companion object {
        const val ESPEAK_CHANNEL = "ai.enjoy.player/espeak"
        const val DIAGNOSTICS_CHANNEL = "ai.enjoy.player/diagnostics"
    }
}
