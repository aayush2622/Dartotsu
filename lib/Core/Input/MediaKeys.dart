import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';

import '../Device/TvMode.dart';
import '../Security/AppLock.dart';

enum MediaKey { playPause, play, pause, forward, rewind, next, previous }

abstract interface class MediaKeyTarget {
  void onMediaKey(MediaKey key);
}

/// The remote's media keys in TV mode. The page opened last gets them. They
/// are consumed on the way down and up, or Android would also hand the press
/// to the media session; without a target they go there as usual.
/// While the app is locked they are consumed and do nothing.
class MediaKeys {
  MediaKeys._();

  static final _targets = <MediaKeyTarget>[];

  static final _keys = {
    LogicalKeyboardKey.mediaPlayPause: MediaKey.playPause,
    LogicalKeyboardKey.headsetHook: MediaKey.playPause,
    LogicalKeyboardKey.mediaPlay: MediaKey.play,
    LogicalKeyboardKey.mediaPause: MediaKey.pause,
    LogicalKeyboardKey.mediaStop: MediaKey.pause,
    LogicalKeyboardKey.mediaFastForward: MediaKey.forward,
    LogicalKeyboardKey.mediaRewind: MediaKey.rewind,
    LogicalKeyboardKey.mediaTrackNext: MediaKey.next,
    LogicalKeyboardKey.mediaTrackPrevious: MediaKey.previous,
  };

  static const _channel = MethodChannel('dartotsu/mediakeys');
  static bool _taken = false;

  static void join(MediaKeyTarget target) {
    _targets.add(target);
    _take(isTvMode);
  }

  static void leave(MediaKeyTarget target) {
    _targets.remove(target);
    if (_targets.isEmpty) _take(false);
  }

  /// The media session plugin sees the keys before Flutter does, so Android
  /// has to be told to send them here first.
  static void _take(bool take) {
    if (_taken == take || !Platform.isAndroid) return;
    _taken = take;
    unawaited(_channel.invokeMethod<void>('take', take));
  }

  static bool handle(KeyEvent event) {
    if (!isTvMode || _targets.isEmpty) return false;
    final key = _keys[event.logicalKey];
    if (key == null) return false;
    if (event is KeyDownEvent && !tvLocked) _targets.last.onMediaKey(key);
    return true;
  }
}
