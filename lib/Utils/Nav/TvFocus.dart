import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'DpadNav.dart';

// The focus look used in TV mode, all of it in this file: restyle TV focus by
// editing the values and the ring below, nothing else.
//
// Two parts: one ring drawn by the d-pad root above every route, sheet and
// dialog around whatever has focus (so full-bleed images, clipped lists and
// plain Material controls are all covered), and a modest scale on the
// focusables that have no look of their own.

/// Outer band of the ring, shows on dark surfaces.
const tvRingOuterColor = Color(0xFFFFFFFF);

/// Inner band of the ring, shows on light surfaces.
const tvRingInnerColor = Color(0xD9000000);

const tvRingOuterWidth = 4.0;
const tvRingInnerWidth = 3.0;

/// Space between the focused item and the ring.
const tvRingGap = 3.0;

/// Scale of a focused item without a look of its own.
const tvFocusScale = 1.06;

/// Passed to `Dpad.wrap(highlight:)` in TV mode.
const tvFocusHighlight = DpadHighlight(
  effects: [TvFocusRing()],
  padding: EdgeInsets.all(tvRingGap + tvRingOuterWidth + tvRingInnerWidth),
);

/// Passed to `Dpad.wrap(theme:)` in TV mode: the ring comes from
/// [tvFocusHighlight], so focusables only scale.
const tvDpadTheme = DpadThemeData(
  effects: [DpadScaleEffect(scale: tvFocusScale)],
);

/// Whether [rect] is a focus that wraps a whole page (the player, the
/// reader), which gets no ring: it would just frame the screen.
bool tvRingSkips(Rect rect, Size screen) =>
    rect.width >= screen.width * 0.85 && rect.height >= screen.height * 0.85;

/// A two-band ring (light outside, dark inside) that reads on any colour
/// scheme, following the focused item's corners.
class TvFocusRing extends DpadHighlightEffect {
  const TvFocusRing();

  @override
  Widget build(BuildContext context, DpadHighlightState state) {
    final screen = MediaQuery.maybeSizeOf(context);
    if (screen != null && tvRingSkips(state.rect, screen)) {
      return const SizedBox.shrink();
    }
    const pad = tvRingGap + tvRingOuterWidth + tvRingInnerWidth;
    final outer = math.min(
      (state.radius ?? 12) + pad,
      state.rect.shortestSide / 2,
    );
    final inner = math.max(0.0, outer - tvRingOuterWidth);
    return state.positioned(
      IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(outer),
            border: Border.all(
              color: tvRingOuterColor,
              width: tvRingOuterWidth,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(tvRingOuterWidth),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(inner),
                border: Border.all(
                  color: tvRingInnerColor,
                  width: tvRingInnerWidth,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool operator ==(Object other) => other is TvFocusRing;

  @override
  int get hashCode => (TvFocusRing).hashCode;
}
