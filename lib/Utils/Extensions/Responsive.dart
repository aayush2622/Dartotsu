import 'package:flutter/widgets.dart';
import 'package:sizer/sizer.dart';

import '../../Core/Device/TvMode.dart';

/// Layout class from `sizer` (`Device.screenType`), fed from `MediaQuery` by the
/// app builder in `main.dart`. `< 600` logical px wide = mobile, `< 1100` =
/// tablet, else desktop. TV mode counts as desktop, with its own values through
/// `responsive(tv:)`.
ScreenType get screenType => isTvMode ? ScreenType.desktop : Device.screenType;

bool get isMobile => screenType == ScreenType.mobile;
bool get isTablet => screenType == ScreenType.tablet;
bool get isDesktop => screenType == ScreenType.desktop;

/// Pick a value per layout class. [tablet] falls back to [mobile], [desktop]
/// to [tablet]. [tv] is used in TV mode only and falls back to [desktop].
T responsive<T>({required T mobile, T? tablet, T? desktop, T? tv}) {
  if (isTvMode) {
    return tvValue(mobile: mobile, tablet: tablet, desktop: desktop, tv: tv);
  }
  return switch (Device.screenType) {
    ScreenType.mobile => mobile,
    ScreenType.tablet => tablet ?? mobile,
    ScreenType.desktop => desktop ?? tablet ?? mobile,
  };
}

/// The single source of truth for spacing, radii and card dimensions.
///
/// Every value scales with the layout class (via [responsive]) so the app
/// feels native on a phone, roomy on desktop and fits the 960x540 TV canvas, without per-widget guesswork.
/// Use these instead of raw pixel constants.
abstract final class Dimens {
  // --- spacing scale ---
  static double get gapXs => responsive(mobile: 4, tablet: 5, desktop: 6);
  static double get gapSm => responsive(mobile: 8, tablet: 10, desktop: 10);
  static double get gap =>
      responsive(mobile: 12, tablet: 14, desktop: 16, tv: 12);
  static double get gapLg =>
      responsive(mobile: 18, tablet: 22, desktop: 24, tv: 18);
  static double get gapXl =>
      responsive(mobile: 28, tablet: 34, desktop: 40, tv: 28);

  // --- page + card padding ---
  static double get pagePad =>
      responsive(mobile: 16, tablet: 20, desktop: 22, tv: 12);
  static double get cardPad =>
      responsive(mobile: 16, tablet: 18, desktop: 18, tv: 14);
  static EdgeInsets get pageInsets => EdgeInsets.symmetric(horizontal: pagePad);
  static EdgeInsets get cardInsets => EdgeInsets.all(cardPad);
  static const EdgeInsets sheetInsets = EdgeInsets.fromLTRB(20, 0, 20, 24);

  // --- radii ---
  static double get radius => 28;
  static double get radiusSm => 20;
  static double get radiusLg => 32;
  static BorderRadius get border => BorderRadius.circular(radius);
  static BorderRadius get borderSm => BorderRadius.circular(radiusSm);
  static BorderRadius get borderLg => BorderRadius.circular(radiusLg);

  // --- poster card base (media / character / staff cards all scale off this) ---
  static double get cardW =>
      responsive(mobile: 112, tablet: 128, desktop: 122, tv: 112);
  static double get cardImageH => cardW * 1.42;
  static double get cardGap => responsive(mobile: 10, tablet: 12, desktop: 12);

  // --- detail poster ---
  static double get detailPosterW =>
      responsive(mobile: 108, tablet: 122, desktop: 118, tv: 96);
  static double get detailPosterH => detailPosterW * 1.46;
}
