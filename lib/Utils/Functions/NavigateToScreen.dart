import 'package:flutter/widgets.dart';

import '../../Core/Preferences/PrefManager.dart';
import '../Animation/WidgetAnimations.dart';
import '../Nav/DpadLayers.dart';
import '../../Core/State/State.dart';

PageRouteBuilder<T> _route<T>(
  Widget page, {
  bool hero = false,
  bool instant = false,
}) => PageRouteBuilder<T>(
  settings: RouteSettings(name: '${page.runtimeType}'),
  opaque: true,
  transitionDuration: instant
      ? Duration.zero
      : animDuration(PrefName.useGlassMode.value ? 260 : 380),
  reverseTransitionDuration: animDuration(
    PrefName.useGlassMode.value ? 200 : 300,
  ),
  pageBuilder: (_, _, _) =>
      page is NativeViewPage ? page : DpadEnter(child: page),
  transitionsBuilder: (_, animation, _, child) {
    if (hero) {
      return FadeTransition(
        opacity: CurvedAnimation(
          parent: animation,
          curve: const Interval(0, 0.5, curve: Curves.easeOut),
        ),
        child: child,
      );
    }
    return child.animatePageTransition(
      animation.value,
      reversing: animation.status == AnimationStatus.reverse,
    );
  },
);

Future<T?> navigateToPage<T>(
  BuildContext context,
  Widget page, {
  bool header = true,
  bool hero = false,
  bool instant = false,
}) => Navigator.of(context).push(_route<T>(page, hero: hero, instant: instant));

Future<T?> replacePage<T extends Object?, R extends Object?>(
  BuildContext context,
  Widget page,
) => Navigator.of(context).pushReplacement<T, R>(_route<T>(page));

/// Whether the page in front is already a [T], so a shortcut need not open another.
bool isOnTop<T extends Widget>() {
  String? name;
  appNavigator?.popUntil((route) {
    name = route.settings.name;
    return true;
  });
  return name == '$T';
}

void popPage<T extends Object?>(BuildContext context, [T? result]) {
  final nav = Navigator.of(context);
  if (nav.canPop()) nav.pop<T>(result);
}

bool _backBusy = false;

bool guardedBack() {
  if (_backBusy) return true;
  final nav = appNavigator;
  if (nav == null || !nav.canPop()) return false;
  _backBusy = true;
  nav.maybePop().whenComplete(() => _backBusy = false);
  return true;
}
