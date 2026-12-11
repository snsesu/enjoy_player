package ai.enjoy.player

import android.content.Context
import android.content.pm.ApplicationInfo
import java.io.File

/**
 * Line-per-event startup trace written to the app-specific external media
 * directory, i.e. `/storage/emulated/0/Android/media/<package>/startup-trace.txt`.
 *
 * Why this exists instead of logcat:
 *
 * * On the device where startup stops before the first Flutter frame, `logcat`
 *   is restricted to the calling app's own UID, so the app's own lines are
 *   invisible, and `/data/data/<package>` (where the Dart log file lives) is
 *   not readable either. Every other channel was verified closed as well:
 *   `am start`, `monkey`, `dumpsys`, `screencap`, `/data/anr`, `/data/tombstones`.
 * * `Android/media/<package>` is exempt from scoped storage, so the file can be
 *   read on-device by the owner (and by Termux) without ADB, while
 *   `Android/data/<package>` cannot.
 *
 * The markers answer exactly one question, which nothing else could answer:
 * how far does a release launch get — Activity created? engine configured?
 * first Flutter frame rendered? Dart main entered?
 *
 * Every write is best-effort. A trace failure must never affect startup, so no
 * method here throws and none of them logs.
 */
object StartupTrace {
    private const val FILE_NAME = "startup-trace.txt"
    private const val CHANNEL_NAME = "ai.enjoy.player/diagnostics"

    /** Guards truncation so one process never erases a previous run's record. */
    @Volatile
    private var runStarted = false

    // getExternalMediaDirs() is deprecated since API 29 but is still the only
    // external directory that other apps may read; see the class comment.
    @Suppress("DEPRECATION")
    private fun writableDir(context: Context): File? = try {
        context.getExternalMediaDirs()?.firstOrNull { it != null && it.canWrite() }
    } catch (_: Throwable) {
        null
    }

    /**
     * Starts the trace file for this process. Called once, before the first
     * marker, so a stale file from an earlier run can never be mistaken for
     * this one.
     */
    @Suppress("DEPRECATION")
    fun beginRun(context: Context?) {
        val ctx = context ?: return
        try {
            if (runStarted) return
            runStarted = true
            val dir = writableDir(ctx) ?: return
            if (!dir.exists() && !dir.mkdirs()) return
            val debuggable =
                (ctx.applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE) != 0
            File(dir, FILE_NAME).writeText(
                "=== run ${System.currentTimeMillis()} package=${ctx.packageName} " +
                    "debuggable=$debuggable channel=$CHANNEL_NAME ===\n",
            )
        } catch (_: Throwable) {
            // Tracing is diagnostic only; never let it affect startup.
        }
    }

    /** Appends one marker line. Safe to call from any thread. */
    @Suppress("DEPRECATION")
    fun mark(context: Context?, line: String) {
        val ctx = context ?: return
        try {
            val dir = writableDir(ctx) ?: return
            if (!dir.exists() && !dir.mkdirs()) return
            File(dir, FILE_NAME).appendText("${System.currentTimeMillis()} $line\n")
        } catch (_: Throwable) {
            // See beginRun().
        }
    }
}
