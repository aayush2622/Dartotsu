import '../State/State.dart';
import 'AppLock.dart';

/// Keeps something that plays quiet while the app lock shows. What was playing
/// when the lock came up, or was asked to play since, goes on after the unlock.
class LockHold {
  final void Function() start;
  final void Function() stop;
  final bool Function() playing;

  /// True while it plays in a window of its own, which the lock does not cover.
  final Live<bool>? floating;

  final _locked = find<AppLock>().locked;
  late final Disposer _watch;
  bool _held = false;
  bool _wanted = false;

  LockHold({
    required this.start,
    required this.stop,
    required this.playing,
    this.floating,
  }) {
    _watch = onAnyChange([_locked, ?floating], _sync);
    _sync();
  }

  bool get held => _held;

  /// Whether a play that was asked for just now would go on.
  bool get wanted => _wanted;

  void _sync() {
    final hold = _locked.value && !(floating?.value ?? false);
    if (hold == _held) return;
    _held = hold;
    if (hold) {
      _wanted = playing();
      if (_wanted) stop();
    } else if (_wanted) {
      start();
    }
  }

  /// Call before every play and pause: false means not now, only the wish is
  /// kept for the unlock.
  bool allow({required bool play}) {
    _wanted = play;
    return !_held;
  }

  /// Stops what started by itself in spite of the lock.
  void started() {
    if (!_held) return;
    _wanted = true;
    stop();
  }

  void dispose() => _watch.dispose();
}
