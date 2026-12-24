/// TV mode preference. Kept import-free so the preferences layer can
/// reference it without depending on the device layer.
enum TvModePref { auto, on, off }

/// Whether the app runs in TV mode: [TvModePref.auto] follows the device,
/// [TvModePref.on] and [TvModePref.off] force it either way.
bool resolveTvMode(TvModePref pref, {required bool deviceIsTv}) =>
    switch (pref) {
      TvModePref.auto => deviceIsTv,
      TvModePref.on => true,
      TvModePref.off => false,
    };

/// TV mode as the app sees it: the [resolved] setting once the preferences
/// are open, the device answer before that.
bool effectiveTvMode({required bool? resolved, required bool deviceIsTv}) =>
    resolved ?? deviceIsTv;
