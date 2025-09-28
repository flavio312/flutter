package com.example.clases

import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    @Override
    fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.getDartExecutor().getBinaryMessenger(),
            com.example.flutter_mvvm_demo.MainActivity.Companion.CHANNEL
        )
            .setMethodCallHandler(
                { call, result ->
                    when (call.method) {
                        "enableScreenshotSecurity" -> {
                            enableScreenshotSecurity()
                            result.success("Screenshot security enabled")
                        }

                        "disableScreenshotSecurity" -> {
                            disableScreenshotSecurity()
                            result.success("Screenshot security disabled")
                        }

                        else -> result.notImplemented()
                    }
                }
            )
    }

    private fun enableScreenshotSecurity() {
        runOnUiThread({
            getWindow().setFlags(
                WindowManager.LayoutParams.FLAG_SECURE,
                WindowManager.LayoutParams.FLAG_SECURE
            )
        })
    }

    private fun disableScreenshotSecurity() {
        runOnUiThread({
            getWindow().clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
        })
    }

    companion object {
        private val CHANNEL = "screenshot_security"
    }
}