import 'package:flutter/widgets.dart';

import '../../Core/State/State.dart';

/// Where [box] is in layout pixels, the space `MediaQuery.sizeOf` measures.
Rect rectInApp(RenderBox box) {
  final app = appOverlayContext?.findRenderObject();
  return box.localToGlobal(Offset.zero, ancestor: app) & box.size;
}

/// Where [box] is in the view's own pixels, the space of a pointer's global
/// position. Differs from [rectInApp] when TV mode scales the app.
Rect rectOnScreen(RenderBox box) => Rect.fromPoints(
  box.localToGlobal(Offset.zero),
  box.localToGlobal(box.size.bottomRight(Offset.zero)),
);
