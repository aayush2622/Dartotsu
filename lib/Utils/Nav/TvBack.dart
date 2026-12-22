import 'dart:async';

import 'package:dpad/dpad.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../Core/Device/TvMode.dart';
import '../../Core/Security/AppLock.dart';
import '../../Core/State/State.dart';

/// The d-pad keys on a TV: the remote's Back is left out, Android reports it.
final tvKeySet = DpadKeySet(
  back: [
    for (final key in DpadKeySet.defaultBack)
      if (key != LogicalKeyboardKey.goBack) key,
  ],
);

/// Back on a TV: one press, one step. It closes the open sheet, dialog or
/// panel, else the page, else goes through the main tabs visited before, then
/// to the side rail, and from there out of the app.
///
/// Android reports the remote's Back button here and only here, so a press
/// can't count twice. With TV mode off this does nothing and Back works as
/// Flutter has it.
class TvBack with WidgetsBindingObserver {
  TvBack._();

  static final instance = TvBack._();

  /// The main screen's own steps (tabs, side rail); false when it has none
  /// left.
  static bool Function()? shell;

  bool _busy = false;

  /// Call before the app is built: the first observer to answer wins.
  void attach() {
    WidgetsBinding.instance.addObserver(this);
    FocusManager.instance.addEarlyKeyEventHandler(_holdOnce);
  }

  void detach() {
    WidgetsBinding.instance.removeObserver(this);
    FocusManager.instance.removeEarlyKeyEventHandler(_holdOnce);
  }

  /// Holding Select opens a sheet or dialog; the repeats that follow must not
  /// press the button that gets focus in it.
  KeyEventResult _holdOnce(KeyEvent event) =>
      isTvMode &&
          event is KeyRepeatEvent &&
          (event.logicalKey == LogicalKeyboardKey.select ||
              event.logicalKey == LogicalKeyboardKey.gameButtonA)
      ? KeyEventResult.handled
      : KeyEventResult.ignored;

  @override
  Future<bool> didPopRoute() async {
    if (!isTvMode || appNavigator == null) return false;
    await press();
    return true;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (isTvMode && state == AppLifecycleState.resumed) _sync();
  }

  Future<void> press() async {
    if (findBuilt<AppLock>()?.locked.value ?? false) return _leave();
    if (_busy) return;
    _busy = true;
    try {
      if (await appNavigator?.maybePop() ?? false) return;
    } finally {
      _busy = false;
    }
    if (shell?.call() ?? false) return;
    await _leave();
  }

  Future<void> _leave() => SystemNavigator.pop();

  /// Android only hands Back over when told that the app wants it. A TV always
  /// does: the tabs and the side rail are steps the navigator knows nothing of.
  bool onNavigation(NavigationNotification notification) {
    _sync();
    return true;
  }

  void _sync() {
    final state = WidgetsBinding.instance.lifecycleState;
    if (state == null || state == AppLifecycleState.detached) return;
    unawaited(SystemNavigator.setFrameworkHandlesBack(true));
  }
}

/// The page on top of the stack.
Route<dynamic>? topRoute(BuildContext context) {
  Route<dynamic>? top;
  Navigator.of(context).popUntil((route) {
    top = route;
    return true;
  });
  return top;
}
