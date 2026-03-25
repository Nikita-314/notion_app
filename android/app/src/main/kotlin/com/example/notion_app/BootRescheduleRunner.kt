package com.example.notion_app

import android.content.Context
import android.os.Handler
import android.os.Looper
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.FlutterInjector
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.GeneratedPluginRegistrant

/**
 * Headless [FlutterEngine] to reschedule date/time notifications after [BOOT_COMPLETED].
 * Event-based reminders still rely on the next foreground [ReminderEventEngine] recovery.
 */
object BootRescheduleRunner {
    private var engine: FlutterEngine? = null

    fun schedule(context: Context) {
        synchronized(this) {
            if (engine != null) return
        }
        val appContext = context.applicationContext
        val main = Handler(Looper.getMainLooper())
        main.post {
            synchronized(this) {
                if (engine != null) return@post
                val loader = FlutterInjector.instance().flutterLoader()
                loader.startInitialization(appContext)
                loader.ensureInitializationCompleteAsync(
                    appContext,
                    null,
                    main,
                    Runnable { runEngine(appContext) },
                )
            }
        }
    }

    @Synchronized
    private fun runEngine(context: Context) {
        if (engine != null) return
        val flutterEngine = FlutterEngine(context)
        GeneratedPluginRegistrant.registerWith(flutterEngine)
        val channel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "notion_app/boot",
        )
        channel.setMethodCallHandler { call, result ->
            if (call.method == "finish") {
                try {
                    flutterEngine.destroy()
                } catch (_: Exception) {
                }
                engine = null
                result.success(null)
            } else {
                result.notImplemented()
            }
        }
        engine = flutterEngine
        flutterEngine.dartExecutor.executeDartEntrypoint(
            DartExecutor.DartEntrypoint(
                "lib/bootstrap/boot_reschedule_entry.dart",
                "bootRescheduleMain",
            ),
        )
    }
}
