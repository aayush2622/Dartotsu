package ani.aayush262.dartotsu.channels

import android.app.Activity
import android.view.KeyEvent
import android.view.Window
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

/**
 * On a TV the remote's media keys go to Flutter while the player is open. The
 * media session plugin takes them from the window first otherwise, and turns
 * fast forward and rewind into next and previous episode.
 */
fun Activity.registerMediaKeys(messenger: BinaryMessenger) {
    MethodChannel(messenger, "dartotsu/mediakeys").setMethodCallHandler { call, result ->
        if (call.method != "take") return@setMethodCallHandler result.notImplemented()
        val current = window.callback
        val wrapped = (current as? MediaKeysFirst)?.wrapped ?: current
        window.callback = if (call.arguments == true) MediaKeysFirst(this, wrapped) else wrapped
        result.success(null)
    }
}

private val mediaKeys = setOf(
    KeyEvent.KEYCODE_HEADSETHOOK,
    KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE,
    KeyEvent.KEYCODE_MEDIA_PLAY,
    KeyEvent.KEYCODE_MEDIA_PAUSE,
    KeyEvent.KEYCODE_MEDIA_STOP,
    KeyEvent.KEYCODE_MEDIA_NEXT,
    KeyEvent.KEYCODE_MEDIA_PREVIOUS,
    KeyEvent.KEYCODE_MEDIA_FAST_FORWARD,
    KeyEvent.KEYCODE_MEDIA_REWIND,
)

private class MediaKeysFirst(
    private val activity: Activity,
    val wrapped: Window.Callback,
) : Window.Callback by wrapped {
    override fun dispatchKeyEvent(event: KeyEvent): Boolean =
        if (event.keyCode in mediaKeys) activity.dispatchKeyEvent(event)
        else wrapped.dispatchKeyEvent(event)
}
