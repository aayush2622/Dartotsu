/// What TV mode changes elsewhere in the app, as plain rules. Import-free so
/// they can be checked without the device or the preferences.
library;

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
