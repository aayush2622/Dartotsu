import 'package:flutter/material.dart';

import '../../Core/Device/TvMode.dart';

extension ContextExtensions on BuildContext {
  Size get mediaQuerySize => MediaQuery.sizeOf(this);

  double get mediaQueryShortestSide => mediaQuerySize.shortestSide;

  /// Bottom bar instead of the side rail. Never in TV mode.
  bool get isPhone =>
      phoneLayoutFor(tvMode: isTvMode, shortestSide: mediaQueryShortestSide);

  TextTheme get textTheme => Theme.of(this).textTheme;

  ThemeData get theme => Theme.of(this);

  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  Color get cardColor => Theme.of(this).cardColor;
}
