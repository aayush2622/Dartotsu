import 'dart:async';

import '../../Api/Discord/DiscordPresence.dart';
import '../../Core/Services/MediaServiceController.dart';
import '../../Core/SourceAlerts/SubCalendar.dart';
import '../../Core/State/State.dart';
import '../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../Utils/Functions/SnackBar.dart';
import '../../Widgets/Components/ScreenState.dart';
import 'DubFeed.dart';

enum CalendarFilter { all, anime, manga }

class CalendarState extends ScreenState {
  final CalendarScreenView view;

  CalendarState(this.view);

  final entries = <CalendarEntry>[].liveList;
  final loading = true.live;
  final failed = false.live;
  final day = 0.live;
  final filter = CalendarFilter.all.live;
  final dubOnly = false.live;
  final dubLoading = false.live;
  final dubFeed = Live<DubFeed?>(null);

  static DateTime dayOf(DateTime t) => DateTime(t.year, t.month, t.day);

  final today = dayOf(DateTime.now());

  StreamSubscription<List<CalendarEntry>>? _sub;

  MediaService get service =>
      find<MediaServiceController>().currentService.value;

  DateTime _day(int offset) =>
      DateTime(today.year, today.month, today.day + offset);

  List<DateTime> get days => [for (var i = -1; i <= 5; i++) _day(i)];

  bool get hasBothKinds =>
      entries.any((e) => e.chapter) && entries.any((e) => !e.chapter);

  bool _shown(CalendarEntry e) {
    final kindOk = switch (filter.value) {
      CalendarFilter.all => true,
      CalendarFilter.manga => e.chapter,
      CalendarFilter.anime => !e.chapter,
    };
    if (!kindOk) return false;
    if (!dubOnly.value) return true;
    if (e.chapter) return false;
    return dubEpisode(e) != null;
  }

  bool get canFilterDub =>
      entries.any((e) => !e.chapter && DubFeed.canMatch(e.media));

  Future<void> toggleDub() async {
    if (dubOnly.value) {
      dubOnly.value = false;
      snackString(getString.dubFilterOff);
      return;
    }
    dubLoading.value = true;
    final loaded = await DubFeed.load();
    if (!mounted) return;
    dubLoading.value = false;
    if (loaded == null) {
      snackString(getString.dubLoadFailed);
      return;
    }
    dubFeed.value = loaded;
    dubOnly.value = true;
    snackString(getString.dubFilterOn);
  }

  int? dubEpisode(CalendarEntry e) =>
      e.chapter ? null : dubFeed.value?.latestEpisode(e.media);

  List<CalendarEntry> get selectedEntries {
    final selected = _day(day.value);
    return [
      for (final e in entries)
        if (dayOf(e.airingAt) == selected && _shown(e)) e,
    ];
  }

  DiscordPresence get presence =>
      DiscordPresence.browsing(getString.calendarTitle);

  @override
  void onInit() => unawaited(load());

  void _show(List<CalendarEntry> list, List<CalendarEntry> extra) {
    entries.value = [...list, ...extra]
      ..sort((a, b) => a.airingAt.compareTo(b.airingAt));
    if (!hasBothKinds) filter.value = CalendarFilter.all;
    loading.value = false;
  }

  Future<void> load() async {
    await _sub?.cancel();
    loading.value = true;
    failed.value = false;
    final done = Completer<void>();
    final extra = view is SubscriptionCalendarView
        ? const <CalendarEntry>[]
        : subscriptionCalendar(serviceId: service.id, chapters: true);

    _sub = view.schedule().listen(
      (list) => _show(list, extra),
      onError: (_) {
        if (entries.isEmpty) _show(const [], extra);
        failed.value = entries.isEmpty;
        loading.value = false;
        if (!done.isCompleted) done.complete();
      },
      onDone: () {
        if (entries.isEmpty) _show(const [], extra);
        loading.value = false;
        if (!done.isCompleted) done.complete();
      },
    );
    await done.future;
  }

  @override
  void onClose() => unawaited(_sub?.cancel());
}
