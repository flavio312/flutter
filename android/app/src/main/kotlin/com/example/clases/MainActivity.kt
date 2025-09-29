package com.example.clases

import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    // 🔴 1. ELIMINAR LA SEGURIDAD POR DEFECTO EN onCreate
    override fun onCreate(savedInstanceState: Bundle?) {
        // La pantalla de Login NO tendrá la bandera FLAG_SECURE
        super.onCreate(savedInstanceState)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.getDartExecutor().getBinaryMessenger(),
            MainActivity.CHANNEL
        )
            .setMethodCallHandler(
                { call, result ->
                    when (call.method) {
                        // Ahora necesitamos AMBAS funciones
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

    // ✅ 2. RESTAURAR/MANTENER LA FUNCIÓN PARA ACTIVAR LA SEGURIDAD
    private fun enableScreenshotSecurity() {
        runOnUiThread({
            window.setFlags(
                WindowManager.LayoutParams.FLAG_SECURE,
                WindowManager.LayoutParams.FLAG_SECURE
            )
        })
    }

    // ✅ 3. MANTENER LA FUNCIÓN PARA DESACTIVAR LA SEGURIDAD
    private fun disableScreenshotSecurity() {
        runOnUiThread({
            window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
        })
    }

    companion object {
        private val CHANNEL = "screenshot_security"
    }
}