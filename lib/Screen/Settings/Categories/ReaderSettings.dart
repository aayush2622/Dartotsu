import 'package:flutter/material.dart';

import '../../Reader/Engine/NovelSpeech.dart';
import '../../Reader/Engine/ReaderSettings.dart';
import '../../Reader/Engine/VolumeKeys.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../../Model/Setting.dart';
import '../../../Core/ThemeManager/language.dart';
import '../../../Widgets/Components/AlertDialogBuilder.dart';
import '../../../Widgets/Components/AppControls.dart';
import '../../../Widgets/Components/ChoiceSheet.dart';
import '../Widgets/SegmentedSetting.dart';
import '../Widgets/SettingRows.dart';
import '../Widgets/SettingsGroup.dart';

typedef ReaderUpdate = void Function(void Function(ReaderSettings s) change);

String readerModeLabel(String id) => switch (id) {
  'auto' => getString.readerModeAuto,
  'ltr' => getString.readerModeLtr,
  'vertical' => getString.readerModeVertical,
  'webtoon' => getString.readerModeWebtoon,
  'continuous' => getString.readerModeContinuous,
  _ => getString.readerModeRtl,
};

String readerTapLabel(String id) => switch (id) {
  'lshaped' => getString.readerTapLShaped,
  'kindle' => getString.readerTapKindle,
  'edge' => getString.readerTapEdge,
  'off' => getString.readerTapOff,
  _ => getString.readerTapDefault,
};

String readerScaleLabel(String id) => switch (id) {
  'width' => getString.readerScaleWidth,
  'height' => getString.readerScaleHeight,
  'original' => getString.readerScaleOriginal,
  'smart' => getString.readerScaleSmart,
  _ => getString.readerScaleFit,
};

String readerBackgroundLabel(String id) => switch (id) {
  'gray' => getString.readerBackgroundGray,
  'white' => getString.readerBackgroundWhite,
  'theme' => getString.readerBackgroundTheme,
  _ => getString.readerBackgroundBlack,
};

String readerFilterLabel(String id) => switch (id) {
  'grayscale' => getString.readerFilterGrayscale,
  'invert' => getString.readerFilterInvert,
  'sepia' => getString.readerFilterSepia,
  _ => getString.readerFilterNone,
};

String readerFilterQualityLabel(String id) => switch (id) {
  'none' => getString.readerFilterQualityNone,
  'low' => getString.readerFilterQualityLow,
  'high' => getString.readerFilterQualityHigh,
  'lanczos' => getString.readerFilterQualityLanczos,
  _ => getString.readerFilterQualityMedium,
};

String readerWideLabel(String id) => switch (id) {
  'split' => getString.readerWideSplit,
  'rotate' => getString.readerWideRotate,
  _ => getString.readerWideOff,
};

String readerFlashColorLabel(String id) => switch (id) {
  'white' => getString.readerFlashWhite,
  'both' => getString.readerFlashBoth,
  _ => getString.readerFlashBlack,
};

String readerOrientationLabel(String id) => switch (id) {
  'portrait' => getString.readerOrientationPortrait,
  'landscape' => getString.readerOrientationLandscape,
  _ => getString.readerOrientationFree,
};

String novelThemeLabel(String id) => switch (id) {
  'light' => getString.novelThemeLight,
  'sepia' => getString.novelThemeSepia,
  'dark' => getString.novelThemeDark,
  'black' => getString.novelThemeBlack,
  _ => getString.novelThemeApp,
};

List<AppSegment<String>> novelAlignSegments(TextDirection direction) {
  final rtl = direction == TextDirection.rtl;
  final left = getString.novelAlignLeft;
  final right = getString.novelAlignRight;
  return [
    AppSegment(
      'start',
      icon: rtl
          ? Icons.format_align_right_rounded
          : Icons.format_align_left_rounded,
      iconSize: 20,
      tooltip: rtl ? right : left,
    ),
    AppSegment(
      'center',
      icon: Icons.format_align_center_rounded,
      iconSize: 20,
      tooltip: getString.novelAlignCenter,
    ),
    AppSegment(
      'justify',
      icon: Icons.format_align_justify_rounded,
      iconSize: 20,
      tooltip: getString.novelAlignJustify,
    ),
    AppSegment(
      'end',
      icon: rtl
          ? Icons.format_align_left_rounded
          : Icons.format_align_right_rounded,
      iconSize: 20,
      tooltip: rtl ? left : right,
    ),
  ];
}

List<Setting> mangaReaderRows(
  BuildContext context, {
  required ReaderSettings settings,
  required ReaderUpdate update,
}) {
  final s = settings;
  return [
    Setting.header(getString.readerSectionReading),
    choiceSetting<String>(
      context,
      name: getString.readerMode,
      icon: Icons.chrome_reader_mode_rounded,
      value: s.mode,
      values: readerModes,
      label: readerModeLabel,
      onPick: (v) => update((x) => x.mode = v),
    ),
    choiceSetting<String>(
      context,
      name: getString.readerMangaAutoMode,
      icon: Icons.menu_book_rounded,
      value: s.mangaMode,
      values: readerSpecificModes,
      label: readerModeLabel,
      onPick: (v) => update((x) => x.mangaMode = v),
    ),
    choiceSetting<String>(
      context,
      name: getString.readerWebtoonAutoMode,
      icon: Icons.view_day_rounded,
      value: s.webtoonMode,
      values: readerSpecificModes,
      label: readerModeLabel,
      onPick: (v) => update((x) => x.webtoonMode = v),
    ),
    if (!s.scrolls) ...[
      choiceSetting<String>(
        context,
        name: getString.readerScale,
        icon: Icons.aspect_ratio_rounded,
        value: s.scale,
        values: readerScales,
        label: readerScaleLabel,
        onPick: (v) => update((x) => x.scale = v),
      ),
      switchSetting(
        getString.readerDoublePage,
        getString.readerDoublePageDesc,
        Icons.menu_book_rounded,
        s.doublePage,
        (v) => update((x) => x.doublePage = v),
      ),
      switchSetting(
        getString.readerDoubleTapZoom,
        getString.readerDoubleTapZoomDesc,
        Icons.zoom_in_rounded,
        s.doubleTapZoom,
        (v) => update((x) => x.doubleTapZoom = v),
      ),
      switchSetting(
        getString.readerAnimate,
        getString.readerAnimateDesc,
        Icons.animation_rounded,
        s.animate,
        (v) => update((x) => x.animate = v),
      ),
      switchSetting(
        getString.readerPageCurl,
        getString.readerPageCurlDesc,
        Icons.auto_stories_rounded,
        s.pageCurl,
        (v) => update((x) => x.pageCurl = v),
      ),
      switchSetting(
        getString.readerPageSound,
        getString.readerPageSoundDesc,
        Icons.volume_up_rounded,
        s.pageTurnSound,
        (v) => update((x) => x.pageTurnSound = v),
      ),
    ] else ...[
      sliderSetting(
        getString.readerSidePadding,
        getString.readerSidePaddingDesc,
        Icons.width_normal_rounded,
        s.sidePadding,
        0,
        30,
        (v) => update((x) => x.sidePadding = v),
      ),
      sliderSetting(
        getString.readerPageGap,
        getString.readerPageGapDesc,
        Icons.vertical_distribute_rounded,
        s.pageGap,
        0,
        32,
        (v) => update((x) => x.pageGap = v),
      ),
    ],
    switchSetting(
      getString.readerCropBorders,
      getString.readerCropBordersDesc,
      Icons.crop_rounded,
      s.cropBorders,
      (v) => update((x) => x.cropBorders = v),
    ),
    choiceSetting<String>(
      context,
      name: getString.readerWidePages,
      icon: Icons.vertical_split_rounded,
      value: s.widePages,
      values: readerWideModes,
      label: readerWideLabel,
      onPick: (v) => update((x) => x.widePages = v),
    ),
    if (s.widePages != 'off')
      switchSetting(
        getString.readerWideInvert,
        getString.readerWideInvertDesc,
        Icons.swap_horiz_rounded,
        s.wideInvert,
        (v) => update((x) => x.wideInvert = v),
      ),
    switchSetting(
      getString.readerLongPressSave,
      getString.readerLongPressSaveDesc,
      Icons.touch_app_rounded,
      s.longPressSave,
      (v) => update((x) => x.longPressSave = v),
    ),
    switchSetting(
      getString.readerAutoNext,
      getString.readerAutoNextDesc,
      Icons.skip_next_rounded,
      s.autoNext,
      (v) => update((x) => x.autoNext = v),
    ),
    sliderSetting(
      getString.readerPreload,
      getString.readerPreloadDesc,
      Icons.downloading_rounded,
      s.preload,
      1,
      12,
      (v) => update((x) => x.preload = v),
    ),
    Setting.header(getString.readerSectionControls),
    choiceSetting<String>(
      context,
      name: getString.readerTapZones,
      icon: Icons.touch_app_rounded,
      value: s.tapZones,
      values: readerTapZones,
      label: readerTapLabel,
      onPick: (v) => update((x) => x.tapZones = v),
    ),
    switchSetting(
      getString.readerInvertTaps,
      getString.readerInvertTapsDesc,
      Icons.swap_horiz_rounded,
      s.invertTaps,
      (v) => update((x) => x.invertTaps = v),
    ),
    sliderSetting(
      getString.readerAutoScrollSpeed,
      getString.readerAutoScrollSpeedDesc,
      Icons.speed_rounded,
      s.autoScrollSpeed,
      1,
      10,
      (v) => update((x) => x.autoScrollSpeed = v),
    ),
    if (VolumeKeys.supported)
      switchSetting(
        getString.readerVolumeKeys,
        getString.readerVolumeKeysDesc,
        Icons.volume_up_rounded,
        s.volumeKeys,
        (v) => update((x) => x.volumeKeys = v),
      ),
    Setting.header(getString.readerSectionDisplay),
    choiceSetting<String>(
      context,
      name: getString.readerBackground,
      icon: Icons.format_color_fill_rounded,
      value: s.background,
      values: readerBackgrounds,
      label: readerBackgroundLabel,
      onPick: (v) => update((x) => x.background = v),
    ),
    choiceSetting<String>(
      context,
      name: getString.readerFilter,
      icon: Icons.filter_b_and_w_rounded,
      value: s.filter,
      values: readerFilters,
      label: readerFilterLabel,
      onPick: (v) => update((x) => x.filter = v),
    ),
    choiceSetting<String>(
      context,
      name: getString.readerFilterQuality,
      icon: Icons.high_quality_rounded,
      value: s.filterQuality,
      values: readerFilterQualities,
      label: readerFilterQualityLabel,
      onPick: (v) => update((x) => x.filterQuality = v),
    ),
    sliderSetting(
      getString.readerDim,
      getString.readerDimDesc,
      Icons.brightness_low_rounded,
      s.dim,
      0,
      80,
      (v) => update((x) => x.dim = v),
    ),
    colorSetting(
      context,
      getString.readerTint,
      Icons.palette_outlined,
      0xFF000000 | s.tint,
      (v) => update((x) => x.tint = v),
    ),
    sliderSetting(
      getString.readerTintStrength,
      getString.readerTintStrengthDesc,
      Icons.opacity_rounded,
      s.tintStrength,
      0,
      80,
      (v) => update((x) => x.tintStrength = v),
    ),
    switchSetting(
      getString.readerFlash,
      getString.readerFlashDesc,
      Icons.flash_on_rounded,
      s.flash,
      (v) => update((x) => x.flash = v),
    ),
    if (s.flash) ...[
      sliderSetting(
        getString.readerFlashDuration,
        '${s.flashDuration} ms',
        Icons.timer_outlined,
        s.flashDuration,
        50,
        600,
        (v) => update((x) => x.flashDuration = v),
      ),
      sliderSetting(
        getString.readerFlashEvery,
        '${s.flashEvery}',
        Icons.pin_rounded,
        s.flashEvery,
        1,
        10,
        (v) => update((x) => x.flashEvery = v),
      ),
      choiceSetting<String>(
        context,
        name: getString.readerFlashColor,
        icon: Icons.format_color_fill_rounded,
        value: s.flashColor,
        values: readerFlashColors,
        label: readerFlashColorLabel,
        onPick: (v) => update((x) => x.flashColor = v),
      ),
    ],
    switchSetting(
      getString.readerPageNumber,
      getString.readerPageNumberDesc,
      Icons.pin_rounded,
      s.pageNumber,
      (v) => update((x) => x.pageNumber = v),
    ),
    switchSetting(
      getString.readerFullscreen,
      getString.readerFullscreenDesc,
      Icons.fullscreen_rounded,
      s.fullscreen,
      (v) => update((x) => x.fullscreen = v),
    ),
    switchSetting(
      getString.readerKeepOn,
      getString.readerKeepOnDesc,
      Icons.brightness_high_rounded,
      s.keepOn,
      (v) => update((x) => x.keepOn = v),
    ),
    choiceSetting<String>(
      context,
      name: getString.readerOrientation,
      icon: Icons.screen_rotation_rounded,
      value: s.orientation,
      values: readerOrientations,
      label: readerOrientationLabel,
      onPick: (v) => update((x) => x.orientation = v),
    ),
    switchSetting(
      getString.readerSaveProgress,
      getString.readerSaveProgressDesc,
      Icons.history_rounded,
      s.saveProgress,
      (v) => update((x) => x.saveProgress = v),
    ),
  ];
}

List<Setting> novelReaderRows(
  BuildContext context, {
  required ReaderSettings settings,
  required ReaderUpdate update,
}) {
  final s = settings;
  return [
    Setting.header(getString.readerSectionNovel),
    sliderSetting(
      getString.novelSize,
      '${s.novelSize}',
      Icons.format_size_rounded,
      s.novelSize,
      10,
      40,
      (v) => update((x) => x.novelSize = v),
    ),
    fontSetting(
      context,
      name: getString.novelFont,
      value: s.novelFont,
      onPick: (v) => update((x) => x.novelFont = v),
    ),
    sliderSetting(
      getString.novelLineHeight,
      s.novelLineHeight.toStringAsFixed(1),
      Icons.format_line_spacing_rounded,
      (s.novelLineHeight * 10).round(),
      10,
      30,
      (v) => update((x) => x.novelLineHeight = v / 10),
    ),
    segmentedSetting<String>(
      name: getString.novelAlign,
      description: getString.novelAlignDesc,
      icon: Directionality.of(context) == TextDirection.rtl
          ? Icons.format_align_right_rounded
          : Icons.format_align_left_rounded,
      label: getString.novelAlign,
      value: s.novelAlign,
      stacked: true,
      onChanged: (v) => update((x) => x.novelAlign = v),
      segments: novelAlignSegments(Directionality.of(context)),
    ),
    sliderSetting(
      getString.novelParagraph,
      '${s.novelParagraph}',
      Icons.density_medium_rounded,
      s.novelParagraph,
      0,
      40,
      (v) => update((x) => x.novelParagraph = v),
    ),
    sliderSetting(
      getString.novelMargin,
      '${s.novelMargin}',
      Icons.width_normal_rounded,
      s.novelMargin,
      0,
      64,
      (v) => update((x) => x.novelMargin = v),
    ),
    sliderSetting(
      getString.novelLetterSpacing,
      (s.novelLetterSpacing / 10).toStringAsFixed(1),
      Icons.space_bar_rounded,
      s.novelLetterSpacing,
      0,
      20,
      (v) => update((x) => x.novelLetterSpacing = v),
    ),
    choiceSetting<String>(
      context,
      name: getString.novelTheme,
      icon: Icons.palette_rounded,
      value: s.novelTheme,
      values: novelThemes,
      label: novelThemeLabel,
      onPick: (v) => update((x) => x.novelTheme = v),
    ),
    switchSetting(
      getString.novelIndent,
      getString.novelIndentDesc,
      Icons.format_indent_increase_rounded,
      s.novelIndent,
      (v) => update((x) => x.novelIndent = v),
    ),
    switchSetting(
      getString.novelPaged,
      getString.novelPagedDesc,
      Icons.auto_stories_rounded,
      s.novelPaged,
      (v) => update((x) => x.novelPaged = v),
    ),
    switchSetting(
      getString.novelTapPaging,
      getString.novelTapPagingDesc,
      Icons.touch_app_rounded,
      s.novelTapPaging,
      (v) => update((x) => x.novelTapPaging = v),
    ),
    Setting.header(getString.novelSectionTranslate),
    Setting.normal(
      name: getString.novelTranslateTo,
      description: s.translateTo.isEmpty
          ? getString.novelTranslateOff
          : completeLanguageName(s.translateTo),
      icon: Icons.translate_rounded,
      isActivity: true,
      onClick: () async {
        final picked = await showChoiceSheet<String>(
          context,
          title: getString.novelTranslateTo,
          icon: Icons.translate_rounded,
          selected: s.translateTo,
          options: [
            ChoiceOption('', getString.novelTranslateOff),
            for (final e in sortedLanguagesMap.entries)
              if (e.value != 'all') ChoiceOption(e.value, e.key),
          ],
        );
        if (picked != null) update((x) => x.translateTo = picked);
      },
    ),
    switchSetting(
      getString.novelBilingual,
      getString.novelBilingualDesc,
      Icons.compare_arrows_rounded,
      s.translateBilingual,
      (v) => update((x) => x.translateBilingual = v),
    ),
    Setting.header(getString.novelSectionSpeech),
    Setting.normal(
      name: getString.novelSpeechVoice,
      description: s.speechVoice.isEmpty
          ? getString.novelSpeechVoiceDefault
          : s.speechVoice.split('|').first,
      icon: Icons.record_voice_over_rounded,
      isActivity: true,
      onClick: () async {
        final voices = await NovelSpeech.voices();
        if (!context.mounted) return;
        final picked = await showChoiceSheet<String>(
          context,
          title: getString.novelSpeechVoice,
          icon: Icons.record_voice_over_rounded,
          selected: s.speechVoice,
          options: [
            ChoiceOption('', getString.novelSpeechVoiceDefault),
            for (final v in voices) ChoiceOption(v.id, v.label),
          ],
        );
        if (picked != null) update((x) => x.speechVoice = picked);
      },
    ),
    sliderSetting(
      getString.novelSpeechRate,
      '${s.speechRate}%',
      Icons.speed_rounded,
      s.speechRate,
      50,
      200,
      (v) => update((x) => x.speechRate = v),
    ),
    sliderSetting(
      getString.novelSpeechPitch,
      '${s.speechPitch}%',
      Icons.graphic_eq_rounded,
      s.speechPitch,
      50,
      200,
      (v) => update((x) => x.speechPitch = v),
    ),
    Setting.header(getString.readerSectionControls),
    sliderSetting(
      getString.readerAutoScrollSpeed,
      getString.readerAutoScrollSpeedDesc,
      Icons.speed_rounded,
      s.autoScrollSpeed,
      1,
      10,
      (v) => update((x) => x.autoScrollSpeed = v),
    ),
    if (VolumeKeys.supported)
      switchSetting(
        getString.readerVolumeKeys,
        getString.readerVolumeKeysDesc,
        Icons.volume_up_rounded,
        s.volumeKeys,
        (v) => update((x) => x.volumeKeys = v),
      ),
    Setting.header(getString.readerSectionDisplay),
    switchSetting(
      getString.novelBold,
      getString.novelBoldDesc,
      Icons.format_bold_rounded,
      s.novelBold,
      (v) => update((x) => x.novelBold = v),
    ),
    switchSetting(
      getString.readerKeepOn,
      getString.readerKeepOnDesc,
      Icons.brightness_high_rounded,
      s.keepOn,
      (v) => update((x) => x.keepOn = v),
    ),
    switchSetting(
      getString.readerFullscreen,
      getString.readerFullscreenDesc,
      Icons.fullscreen_rounded,
      s.fullscreen,
      (v) => update((x) => x.fullscreen = v),
    ),
    switchSetting(
      getString.readerSaveProgress,
      getString.readerSaveProgressDesc,
      Icons.history_rounded,
      s.saveProgress,
      (v) => update((x) => x.saveProgress = v),
    ),
  ];
}

void _updateReader(void Function(ReaderSettings s) change) =>
    ReaderPrefs.update(change);

List<Setting> _readerReset(BuildContext context) => [
  const Setting.header(''),
  Setting.normal(
    name: getString.readerReset,
    description: getString.readerResetDesc,
    icon: Icons.restart_alt_rounded,
    onClick: () =>
        AlertDialogBuilder(context)
            .setTitle(getString.readerReset)
            .setMessage(getString.readerResetConfirm)
            .setNegativeButton(getString.cancel, null)
            .setPositiveButton(getString.reset, ReaderPrefs.reset)
            .show(),
  ),
];

List<Setting> mangaReaderSettings(BuildContext context) {
  final w = ReaderPrefs.webtoonBase;
  return [
    ...mangaReaderRows(
      context,
      settings: ReaderPrefs.global.value,
      update: _updateReader,
    ),
    Setting.header(getString.readerWebtoon),
    choiceSetting<String>(
      context,
      name: getString.readerMode,
      icon: Icons.view_day_rounded,
      value: w.mode,
      values: readerModes,
      label: readerModeLabel,
      onPick: (v) => ReaderPrefs.updateWebtoon((x) => x.mode = v),
    ),
    sliderSetting(
      getString.readerSidePadding,
      getString.readerSidePaddingDesc,
      Icons.width_normal_rounded,
      w.sidePadding,
      0,
      30,
      (v) => ReaderPrefs.updateWebtoon((x) => x.sidePadding = v),
    ),
    sliderSetting(
      getString.readerPageGap,
      getString.readerPageGapDesc,
      Icons.vertical_distribute_rounded,
      w.pageGap,
      0,
      32,
      (v) => ReaderPrefs.updateWebtoon((x) => x.pageGap = v),
    ),
    switchSetting(
      getString.readerCropBorders,
      getString.readerCropBordersDesc,
      Icons.crop_rounded,
      w.cropBorders,
      (v) => ReaderPrefs.updateWebtoon((x) => x.cropBorders = v),
    ),
    ..._readerReset(context),
  ];
}

List<Setting> novelReaderSettings(BuildContext context) => [
  ...novelReaderRows(
    context,
    settings: ReaderPrefs.global.value,
    update: _updateReader,
  ),
  ..._readerReset(context),
];

Map<String, SectionStyle> get mangaReaderSectionIcons => {
  getString.readerSectionReading: SectionStyle(
    Icons.chrome_reader_mode_rounded,
    getString.secReaderReading,
  ),
  getString.readerSectionControls: SectionStyle(
    Icons.touch_app_rounded,
    getString.secReaderControls,
  ),
  getString.readerSectionDisplay: SectionStyle(
    Icons.palette_outlined,
    getString.secReaderDisplay,
  ),
};

Map<String, SectionStyle> get novelReaderSectionIcons => {
  getString.readerSectionNovel: SectionStyle(
    Icons.menu_book_rounded,
    getString.secNovelText,
  ),
  getString.novelSectionTranslate: SectionStyle(
    Icons.translate_rounded,
    getString.secNovelTranslate,
  ),
  getString.novelSectionSpeech: SectionStyle(
    Icons.record_voice_over_rounded,
    getString.secNovelSpeech,
  ),
  getString.readerSectionControls: SectionStyle(
    Icons.touch_app_rounded,
    getString.secReaderControls,
  ),
  getString.readerSectionDisplay: SectionStyle(
    Icons.palette_outlined,
    getString.secReaderDisplay,
  ),
};
