import '../../Core/Device/TvMode.dart';
import '../../Core/State/State.dart';

final _keyboardMode = false.live;

bool get usingKeyboard =>
    keyboardModeFor(tvMode: isTvMode, requested: _keyboardMode.value);

set usingKeyboard(bool value) {
  final next = keyboardModeFor(tvMode: isTvMode, requested: value);
  if (_keyboardMode.value != next) _keyboardMode.value = next;
}
