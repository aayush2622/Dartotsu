package ani.aayush262.dartotsu.channels

import android.app.Activity
import android.app.UiModeManager
import android.content.Context
import android.content.pm.PackageManager
import android.content.res.Configuration
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

fun Activity.registerDevice(messenger: BinaryMessenger) {
    MethodChannel(messenger, "dartotsu/device")
        .setMethodCallHandler { call, result ->
            when (call.method) {
                "isTv" -> result.success(isTv())
                else -> result.notImplemented()
            }
        }
}

private fun Context.isTv(): Boolean {
    val uiMode = getSystemService(Context.UI_MODE_SERVICE) as? UiModeManager
    if (uiMode?.currentModeType == Configuration.UI_MODE_TYPE_TELEVISION) return true
    return packageManager.hasSystemFeature(PackageManager.FEATURE_LEANBACK) ||
        packageManager.hasSystemFeature("amazon.hardware.fire_tv")
}
