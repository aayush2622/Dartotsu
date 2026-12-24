/// What TV mode changes elsewhere in the app, as plain rules. No app or
/// Flutter imports, so they can be checked without the device or the preferences.
library;

import 'dart:math' as math;

/// Whether focus is drawn for keys. In TV mode it always is: there is no
/// pointer to fall back to, so a stray hover or touch never hides it.
bool keyboardModeFor({required bool tvMode, required bool requested}) =>
    tvMode || requested;

/// Whether the glass look is applied. TV mode never applies it, whatever the
/// stored setting says; the setting itself is left alone.
bool glassFor({required bool tvMode, required bool stored}) =>
    stored && !tvMode;

/// The decoded image cache cap. TV mode keeps less: it shows fewer, larger
/// posters and runs on sticks with under 1 GB of memory.
({int bytes, int count}) imageCacheFor({
  required bool tvMode,
  required bool mobile,
}) {
  if (tvMode) return (bytes: 48 << 20, count: 150);
  return (bytes: (mobile ? 96 : 192) << 20, count: 400);
}

/// The canvas TV mode is laid out on.
const tvCanvasWidth = 960.0;
const tvCanvasHeight = 540.0;

/// The logical size TV mode lays out on for a [width] x [height] screen:
/// exactly 960x540 on a 16:9 screen, whatever its density. Any other shape
/// gets the canvas made longer on its longer side, so nothing is cut off,
/// stretched or framed by black bars. Whole pixels, so a panel that is almost
/// 16:9 (1366x768) still gets 960x540.
({double width, double height}) tvCanvasFor(double width, double height) {
  if (width <= 0 || height <= 0) {
    return (width: tvCanvasWidth, height: tvCanvasHeight);
  }
  final scale = math.min(width / tvCanvasWidth, height / tvCanvasHeight);
  return (
    width: (width / scale).roundToDouble(),
    height: (height / scale).roundToDouble(),
  );
}

/// Overscan-safe margins on that canvas, 5% of each side.
const tvOverscanX = tvCanvasWidth * 0.05;
const tvOverscanY = tvCanvasHeight * 0.05;

/// Start margin in front of the side rail, which already keeps [own] pixels
/// free around itself.
double tvRailInset(double safe, {double own = 16}) => math.max(0, safe - own);

/// Whether the phone layout (bottom bar) is used. Never in TV mode.
bool phoneLayoutFor({required bool tvMode, required double shortestSide}) =>
    !tvMode && shortestSide < 700;

/// The value for TV mode: its own, else the closest layout class.
T tvValue<T>({required T mobile, T? tablet, T? desktop, T? tv}) =>
    tv ?? desktop ?? tablet ?? mobile;
