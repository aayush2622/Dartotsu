import 'package:flutter/widgets.dart';

import '../Api/Discord/DiscordPresence.dart';
import '../Core/Device/TvMode.dart';
import '../Core/Services/MediaServiceController.dart';
import '../Core/State/State.dart';
import '../Utils/Nav/DpadLayers.dart';
import '../Utils/Nav/FocusReturn.dart';
import '../Utils/Nav/TabTrail.dart';
import '../Utils/Nav/TvBack.dart';
import '../Widgets/Components/ScreenState.dart';
import 'Feed/FeedTabs.dart';

class MainState extends ScreenState {
  final VoidCallback onPresenceChanged;

  MainState({required this.onPresenceChanged});

  MediaServiceController get services => find();

  late final tab = homeTabIndex(services.currentService.value).live;
  final built = <int>{};
  Disposer? _serviceSub;
  Disposer? _tabSub;

  final _trail = TabTrail();
  final _marks = <int, FocusMark>{};
  FocusNode? _lastFocus;

  DiscordPresence get presence {
    final tabs = feedTabsFor(services.currentService.value);
    final label = tabs[tab.value.clamp(0, tabs.length - 1)].label;
    return DiscordPresence.browsing(
      label.toLowerCase() == 'home'
          ? 'On the home screen'
          : 'Browsing ${label.toLowerCase()}',
    );
  }

  @override
  void onInit() {
    built.add(tab.value);
    _tabSub = onChange(tab, (_) => onPresenceChanged());
    _serviceSub = onChange(services.currentService, (_) {
      final home = homeTabIndex(services.currentService.value);
      built
        ..clear()
        ..add(home);
      _trail.clear();
      _marks.clear();
      _lastFocus = null;
      tab.value = home;
    });
    TvBack.shell = _back;
    FocusManager.instance.addListener(_noteFocus);
  }

  @override
  void onClose() {
    if (TvBack.shell == _back) TvBack.shell = null;
    FocusManager.instance.removeListener(_noteFocus);
    _serviceSub?.dispose();
    _tabSub?.dispose();
  }

  /// Remembers the last focused item of the open tab's page.
  void _noteFocus() {
    if (!isTvMode || !mounted) return;
    final node = FocusManager.instance.primaryFocus;
    if (node == null || node is FocusScopeNode || isOnShell(node)) return;
    if (_scope?.hasFocus ?? false) _lastFocus = node;
  }

  FocusScopeNode? get _scope =>
      mounted ? FocusScope.of(context, createDependency: false) : null;

  void _leaveTab() {
    final mark = FocusMark.of(_lastFocus);
    if (mark != null) _marks[tab.value] = mark;
    _lastFocus = null;
  }

  /// Back on the main screen: the tab visited before, then the side rail.
  bool _back() {
    final previous = _trail.back();
    if (previous == null) {
      return !isOnShell(FocusManager.instance.primaryFocus) && focusShell();
    }
    _leaveTab();
    _show(previous);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      FocusReturn.bring(
        _marks[previous],
        () => _scope,
        topRoute(context),
        skip: isOnShell,
        orElse: focusShell,
      );
    });
    return true;
  }

  void select(int index) {
    if (isTvMode && index != tab.value) {
      _trail.visit(from: tab.value, to: index);
      _leaveTab();
    }
    _show(index);
  }

  void _show(int index) {
    built.add(index);
    tab.value = index;
  }
}
