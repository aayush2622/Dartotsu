import 'dart:async';

import 'package:flutter/widgets.dart';

import '../Api/Discord/DiscordPresence.dart';
import '../Core/Services/MediaServiceController.dart';
import '../Core/State/State.dart';
import '../Core/ThemeManager/LanguageSwitcher.dart';
import '../Utils/Functions/SnackBar.dart';
import '../Widgets/Components/ScreenState.dart';
import 'Feed/FeedNavigation.dart';
import 'Feed/FeedTabs.dart';

class MainState extends ScreenState {
  final VoidCallback onPresenceChanged;

  MainState({required this.onPresenceChanged});

  MediaServiceController get services => find();

  late final tab = homeTabIndex(services.currentService.value).live;
  final mayLeave = false.live;
  Timer? _leaveTimer;

  /// Android's first Back with nothing left to close only asks.
  void askBeforeLeaving() {
    mayLeave.value = true;
    snackString(getString.pressBackAgain);
    _leaveTimer?.cancel();
    _leaveTimer = Timer(
      const Duration(seconds: 2),
      () => mayLeave.value = false,
    );
  }

  final built = <int>{};
  Disposer? _serviceSub;
  Disposer? _tabSub;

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
      tab.value = home;
    });
  }

  @override
  void onClose() {
    _leaveTimer?.cancel();
    _serviceSub?.dispose();
    _tabSub?.dispose();
  }

  void select(int index) {
    if (index == tab.value) return _searchFrom(index);
    built.add(index);
    tab.value = index;
  }

  void _searchFrom(int index) {
    final service = services.currentService.value;
    final view = service.searchView;
    final tabs = feedTabsFor(service);
    if (view == null || index >= tabs.length) return;
    final type = tabs[index].type;
    openSearch(context, service, type: view.types.contains(type) ? type : null);
  }
}
