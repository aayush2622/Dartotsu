import 'dart:math' as math;

import 'package:flutter/painting.dart';

import '../../../Core/Preferences/PrefManager.dart';
import '../../../Core/Fonts/AppFonts.dart';
import '../../../Core/State/State.dart';

const _globalKey = 'readerSettings';
const _webtoonKey = 'webtoonReaderSettings';

const readerModes = ['auto', 'rtl', 'ltr', 'vertical', 'webtoon', 'continuous'];
const readerSpecificModes = ['rtl', 'ltr', 'vertical', 'webtoon', 'continuous'];
const readerTapZones = ['default', 'lshaped', 'kindle', 'edge', 'off'];
const readerScales = ['fit', 'width', 'height', 'original', 'smart'];
const readerBackgrounds = ['black', 'gray', 'white', 'theme'];
const readerFilters = ['none', 'grayscale', 'invert', 'sepia'];
const readerFilterQualities = ['none', 'low', 'medium', 'high', 'lanczos'];
const readerOrientations = ['free', 'portrait', 'landscape'];
const readerWideModes = ['off', 'split', 'rotate'];
const readerFlashColors = ['black', 'white', 'both'];
const readerDefaultTint = 0xFF9E50;
const novelThemes = ['theme', 'light', 'sepia', 'dark', 'black'];
const novelAligns = ['start', 'center', 'justify', 'end'];

bool isScrollMode(String mode) =>
    mode == 'webtoon' || mode == 'continuous' || mode == 'vertical-scroll';

final _longStrip = RegExp(
  r'manhwa|manhua|webtoon|long strip',
  caseSensitive: false,
);

bool isWebtoonMedia({
  String? format,
  String? country,
  Iterable<String> labels = const [],
}) {
  final kind = (format ?? '').toUpperCase();
  if (kind == 'MANHWA' || kind == 'MANHUA') return true;
  if (labels.any(_longStrip.hasMatch)) return true;
  final origin = (country ?? '').toUpperCase();
  return origin == 'KR' || origin == 'CN';
}

class ReaderSettings {
  final Map<String, Object?> _v;
  String autoMode;

  ReaderSettings([Map<String, Object?>? values, this.autoMode = 'rtl'])
    : _v = {...?values};

  Map<String, Object?> toJson() => {..._v};

  ReaderSettings copy() => ReaderSettings(_v, autoMode);

  ReaderSettings merged(Map<String, Object?> overrides) {
    final next = {..._v, ...overrides};
    // Old per-title saves only stored novelJustify; don't let an inherited align hide that.
    if (overrides.containsKey('novelJustify') &&
        !overrides.containsKey('novelAlign')) {
      next.remove('novelAlign');
    }
    return ReaderSettings(next, autoMode);
  }

  Map<String, Object?> diff(ReaderSettings base) => {
    for (final e in _v.entries)
      if (base._v[e.key] != e.value) e.key: e.value,
  };

  T _get<T>(String key, T fallback) {
    final value = _v[key];
    if (value is T) return value;
    if (fallback is double && value is num) return value.toDouble() as T;
    if (fallback is int && value is num) return value.toInt() as T;
    return fallback;
  }

  String get mode => _get('mode', 'auto');
  set mode(String v) => _v['mode'] = v;
  String get mangaMode => _get('mangaMode', 'rtl');
  set mangaMode(String v) => _v['mangaMode'] = v;
  String get webtoonMode => _get('webtoonMode', 'webtoon');
  set webtoonMode(String v) => _v['webtoonMode'] = v;
  String get effectiveMode => mode == 'auto' ? autoMode : mode;
  bool get scrolls => isScrollMode(effectiveMode);
  bool get reversed => effectiveMode == 'rtl';
  bool get vertical => effectiveMode == 'vertical';

  String get tapZones => _get('tapZones', 'default');
  set tapZones(String v) => _v['tapZones'] = v;
  bool get invertTaps => _get('invertTaps', false);
  set invertTaps(bool v) => _v['invertTaps'] = v;
  String get scale => _get('scale', 'fit');
  set scale(String v) => _v['scale'] = v;
  bool get doublePage => _get('doublePage', false);
  set doublePage(bool v) => _v['doublePage'] = v;
  bool get doubleTapZoom => _get('doubleTapZoom', true);
  set doubleTapZoom(bool v) => _v['doubleTapZoom'] = v;
  String get background => _get('background', 'theme');
  set background(String v) => _v['background'] = v;
  bool get pageNumber => _get('pageNumber', true);
  set pageNumber(bool v) => _v['pageNumber'] = v;
  bool get fullscreen => _get('fullscreen', true);
  set fullscreen(bool v) => _v['fullscreen'] = v;
  bool get keepOn => _get('keepOn', true);
  set keepOn(bool v) => _v['keepOn'] = v;
  bool get animate => _get('animate', true);
  set animate(bool v) => _v['animate'] = v;
  bool get pageCurl => _get('pageCurl', false);
  set pageCurl(bool v) => _v['pageCurl'] = v;
  bool get pageTurnSound => _get('pageTurnSound', false);
  set pageTurnSound(bool v) => _v['pageTurnSound'] = v;
  int get preload => _get('preload', 3);
  set preload(int v) => _v['preload'] = v;
  bool get autoNext => _get('autoNext', true);
  set autoNext(bool v) => _v['autoNext'] = v;
  String get filter => _get('filter', 'none');
  set filter(String v) => _v['filter'] = v;
  String get filterQuality => _get('filterQuality', 'medium');
  set filterQuality(String v) => _v['filterQuality'] = v;
  int get dim => _get('dim', 0);
  set dim(int v) => _v['dim'] = v;
  int get sidePadding => _get('sidePadding', 0);
  set sidePadding(int v) => _v['sidePadding'] = v;
  int get pageGap => _get('pageGap', 0);
  set pageGap(int v) => _v['pageGap'] = v;
  String get orientation => _get('orientation', 'free');
  set orientation(String v) => _v['orientation'] = v;
  bool get cropBorders => _get('cropBorders', false);
  set cropBorders(bool v) => _v['cropBorders'] = v;
  bool get longPressSave => _get('longPressSave', true);
  set longPressSave(bool v) => _v['longPressSave'] = v;
  bool get volumeKeys => _get('volumeKeys', false);
  set volumeKeys(bool v) => _v['volumeKeys'] = v;
  String get widePages => _get('widePages', 'off');
  set widePages(String v) => _v['widePages'] = v;
  bool get wideInvert => _get('wideInvert', false);
  set wideInvert(bool v) => _v['wideInvert'] = v;
  bool get flash => _get('flash', false);
  set flash(bool v) => _v['flash'] = v;
  int get flashDuration => _get('flashDuration', 100).clamp(20, 1000);
  set flashDuration(int v) => _v['flashDuration'] = v;
  int get flashEvery => math.max(1, _get('flashEvery', 1));
  set flashEvery(int v) => _v['flashEvery'] = v;
  String get flashColor => _get('flashColor', 'black');
  set flashColor(String v) => _v['flashColor'] = v;
  int get tint => _get('tint', readerDefaultTint) & 0xFFFFFF;
  set tint(int v) => _v['tint'] = v & 0xFFFFFF;
  int get tintStrength => _get('tintStrength', 0).clamp(0, 80);
  set tintStrength(int v) => _v['tintStrength'] = v;
  int get autoScrollSpeed => _get('autoScrollSpeed', 4);
  set autoScrollSpeed(int v) => _v['autoScrollSpeed'] = v;
  bool get saveProgress => _get('saveProgress', true);
  set saveProgress(bool v) => _v['saveProgress'] = v;

  int get novelSize => _get('novelSize', 18);
  set novelSize(int v) => _v['novelSize'] = v;
  String get novelFont => migrateFont(_get('novelFont', bundledFont));
  set novelFont(String v) => _v['novelFont'] = v;
  double get novelLineHeight => _get('novelLineHeight', 1.7);
  set novelLineHeight(double v) => _v['novelLineHeight'] = v;
  int get novelMargin => _get('novelMargin', 20);
  set novelMargin(int v) => _v['novelMargin'] = v;
  String get novelTheme => _get('novelTheme', 'theme');
  set novelTheme(String v) => _v['novelTheme'] = v;
  bool get novelJustify => _get('novelJustify', false);
  set novelJustify(bool v) => _v['novelJustify'] = v;
  String get novelAlign {
    final stored = _v['novelAlign'];
    if (stored is String && novelAligns.contains(stored)) return stored;
    return novelJustify ? 'justify' : 'start';
  }

  set novelAlign(String v) {
    final next = novelAligns.contains(v) ? v : 'start';
    _v['novelAlign'] = next;
    _v['novelJustify'] = next == 'justify';
  }

  TextAlign get novelTextAlign => switch (novelAlign) {
    'center' => TextAlign.center,
    'justify' => TextAlign.justify,
    'end' => TextAlign.end,
    _ => TextAlign.start,
  };
  bool get novelBold => _get('novelBold', false);
  set novelBold(bool v) => _v['novelBold'] = v;
  bool get novelIndent => _get('novelIndent', false);
  set novelIndent(bool v) => _v['novelIndent'] = v;
  int get novelLetterSpacing => _get('novelLetterSpacing', 0);
  set novelLetterSpacing(int v) => _v['novelLetterSpacing'] = v;
  bool get novelTapPaging => _get('novelTapPaging', false);
  set novelTapPaging(bool v) => _v['novelTapPaging'] = v;
  bool get novelPaged => _get('novelPaged', false);
  set novelPaged(bool v) => _v['novelPaged'] = v;
  bool get translateBilingual => _get('translateBilingual', false);
  set translateBilingual(bool v) => _v['translateBilingual'] = v;
  String get translateTo => _get('translateTo', '');
  set translateTo(String v) => _v['translateTo'] = v;
  String get speechVoice => _get('speechVoice', '');
  set speechVoice(String v) => _v['speechVoice'] = v;
  int get speechRate => _get('speechRate', 100);
  set speechRate(int v) => _v['speechRate'] = v;
  int get speechPitch => _get('speechPitch', 100);
  set speechPitch(int v) => _v['speechPitch'] = v;
  int get novelParagraph => _get('novelParagraph', 12);
  set novelParagraph(int v) => _v['novelParagraph'] = v;
}

class ReaderPrefs {
  ReaderPrefs._();

  /// Layout settings webtoons keep for themselves; the rest is shared.
  static const webtoonKeys = {'mode', 'sidePadding', 'pageGap', 'cropBorders'};

  static final global = Live<ReaderSettings>(_load(_globalKey));

  /// Only the [webtoonKeys] that differ from [global].
  static final webtoon = Live<ReaderSettings>(_load(_webtoonKey));

  static ReaderSettings get webtoonBase =>
      global.value.merged(webtoon.value.toJson());

  static ReaderSettings _load(String key) {
    final raw = PrefManager.getCustomVal<Map>(
      key,
      location: PrefLocation.READER,
    );
    return raw == null
        ? ReaderSettings()
        : ReaderSettings(Map<String, Object?>.from(raw));
  }

  static void _save(
    Live<ReaderSettings> store,
    String key,
    ReaderSettings next,
  ) {
    store.value = next;
    PrefManager.setCustomVal<Map>(
      key,
      next.toJson(),
      location: PrefLocation.READER,
    );
  }

  static void update(void Function(ReaderSettings s) change) {
    final next = global.value.copy();
    change(next);
    _save(global, _globalKey, next);
  }

  static void updateWebtoon(void Function(ReaderSettings s) change) {
    final before = webtoonBase;
    final next = before.copy();
    change(next);
    final shared = next.diff(before);
    final own = {
      for (final key in webtoonKeys)
        if (shared.containsKey(key)) key: shared.remove(key),
    };
    if (shared.isNotEmpty) {
      _save(global, _globalKey, global.value.merged(shared));
    }
    if (own.isNotEmpty) {
      _save(webtoon, _webtoonKey, webtoon.value.merged(own));
    }
  }

  static void reload() {
    global.value = _load(_globalKey);
    webtoon.value = _load(_webtoonKey);
  }

  static void reset() {
    global.value = ReaderSettings();
    webtoon.value = ReaderSettings();
    PrefManager.removeCustomVal(_globalKey, location: PrefLocation.READER);
    PrefManager.removeCustomVal(_webtoonKey, location: PrefLocation.READER);
  }
}
