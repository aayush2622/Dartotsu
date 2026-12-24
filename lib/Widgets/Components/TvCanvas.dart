import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../Core/Device/TvMode.dart';

/// Lays the whole app out on the fixed TV canvas ([tvCanvasFor]) and scales
/// it to the screen. Sits in the app builder, above the navigator, so every
/// route, sheet, dialog and overlay is inside it. Does nothing outside TV mode.
///
/// Below it `MediaQuery` describes the canvas: sizes and insets in canvas
/// pixels, and a pixel ratio of physical pixels per canvas pixel. The scale is
/// a paint transform, so text is drawn at the screen's own resolution.
/// `localToGlobal` still answers in screen pixels: use `rectInApp` to compare
/// a widget with `MediaQuery` sizes and `rectOnScreen` to compare it with
/// pointer positions.
class TvCanvas extends StatelessWidget {
  final Widget child;

  const TvCanvas({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    if (!isTvMode) return child;
    final data = tvCanvasMedia(MediaQuery.of(context));
    return FittedBox(
      fit: BoxFit.fill,
      child: SizedBox.fromSize(
        size: data.size,
        child: MediaQuery(data: data, child: child),
      ),
    );
  }
}

/// [screen] as seen from inside the TV canvas.
MediaQueryData tvCanvasMedia(MediaQueryData screen) {
  final canvas = tvCanvasFor(screen.size.width, screen.size.height);
  final x = screen.size.width <= 0 ? 1.0 : canvas.width / screen.size.width;
  final y = screen.size.height <= 0 ? 1.0 : canvas.height / screen.size.height;
  EdgeInsets scaled(EdgeInsets e) =>
      EdgeInsets.fromLTRB(e.left * x, e.top * y, e.right * x, e.bottom * y);
  return screen.copyWith(
    size: Size(canvas.width, canvas.height),
    devicePixelRatio: screen.devicePixelRatio / x,
    padding: scaled(screen.padding),
    viewPadding: scaled(screen.viewPadding),
    viewInsets: scaled(screen.viewInsets),
    systemGestureInsets: scaled(screen.systemGestureInsets),
    displayFeatures: const [],
  );
}

/// Physical pixels per layout pixel, for code without a context. The same
/// value `MediaQuery.devicePixelRatioOf` gives inside the app.
double get appPixelRatio {
  final views = WidgetsBinding.instance.platformDispatcher.views;
  if (views.isEmpty) return 2;
  final view = views.first;
  if (!isTvMode || view.physicalSize.isEmpty) return view.devicePixelRatio;
  final size = view.physicalSize;
  return size.width / tvCanvasFor(size.width, size.height).width;
}

/// The overscan margins of TV mode, zero otherwise.
EdgeInsets get tvOverscan => isTvMode
    ? const EdgeInsets.symmetric(horizontal: tvOverscanX, vertical: tvOverscanY)
    : EdgeInsets.zero;

/// Adds the overscan margins to `MediaQuery.padding` for a page that draws to
/// the edges itself: it keeps its content clear of them the way it already
/// does for a status bar.
class TvOverscanPadding extends StatelessWidget {
  final WidgetBuilder builder;

  const TvOverscanPadding({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    if (!isTvMode) return builder(context);
    final data = MediaQuery.of(context);
    EdgeInsets atLeast(EdgeInsets e) => EdgeInsets.fromLTRB(
      math.max(e.left, tvOverscanX),
      math.max(e.top, tvOverscanY),
      math.max(e.right, tvOverscanX),
      math.max(e.bottom, tvOverscanY),
    );
    return MediaQuery(
      data: data.copyWith(
        padding: atLeast(data.padding),
        viewPadding: atLeast(data.viewPadding),
      ),
      child: Builder(builder: builder),
    );
  }
}

/// Keeps a bottom sheet clear of the overscan margins: the panel starts below
/// the top one and still reaches the bottom of the screen, its content ends
/// above the bottom one. Only `viewPadding` carries that margin, which is what
/// the sheet panels add; `padding` would make the lists inside add it again.
class TvSheetMargins extends StatelessWidget {
  final Widget child;

  const TvSheetMargins({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    if (!isTvMode) return child;
    final data = MediaQuery.of(context);
    final safe = data.viewPadding;
    // An open keyboard already lifts the sheet off the bottom edge.
    final bottom = data.viewInsets.bottom > 0 ? 0.0 : tvOverscanY;
    return Padding(
      padding: const EdgeInsets.only(top: tvOverscanY),
      child: MediaQuery(
        data: data.copyWith(
          viewPadding: safe.copyWith(bottom: math.max(safe.bottom, bottom)),
        ),
        child: child,
      ),
    );
  }
}

/// The side margins a full-bleed page still has to apply to its own content.
/// Zero outside TV mode.
EdgeInsetsDirectional tvSideInsets(BuildContext context) {
  if (!isTvMode) return EdgeInsetsDirectional.zero;
  final p = MediaQuery.paddingOf(context);
  final rtl = Directionality.of(context) == TextDirection.rtl;
  return EdgeInsetsDirectional.only(
    start: rtl ? p.right : p.left,
    end: rtl ? p.left : p.right,
  );
}

/// [tvSideInsets] around a box.
class TvSides extends StatelessWidget {
  final Widget child;

  const TvSides({super.key, required this.child});

  @override
  Widget build(BuildContext context) =>
      isTvMode ? SafeArea(top: false, bottom: false, child: child) : child;
}

/// [tvSideInsets] around a sliver.
Widget tvSliverSides(Widget sliver) => isTvMode
    ? SliverSafeArea(key: sliver.key, top: false, bottom: false, sliver: sliver)
    : sliver;
