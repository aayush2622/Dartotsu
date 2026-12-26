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
  final seasonOffset = 0.live;
  final filter = CalendarFilter.all.live;
  final dubOnly = false.live;
  final dubLoading = false.live;
  final dubFeed = Live<DubFeed?>(null);

  static DateTime dayOf(DateTime t) => DateTime(t.year, t.month, t.day);

  final today = dayOf(DateTime.now());

  StreamSubscription<List<CalendarEntry>>? _sub;

  MediaService get service =>
      find<MediaServiceController>().currentService.value;

  /// 0 = winter (Dec–Feb), 1 = spring, 2 = summer, 3 = fall.
  static int _seasonOf(DateTime t) {
    final m = t.month;
    if (m == 12 || m <= 2) return 0;
    if (m <= 5) return 1;
    if (m <= 8) return 2;
    return 3;
  }

  static DateTime _seasonStartOf(DateTime t) {
    final m = t.month, y = t.year;
    if (m == 12 || m <= 2) return DateTime(m == 12 ? y : y - 1, 12, 1);
    if (m <= 5) return DateTime(y, 3, 1);
    if (m <= 8) return DateTime(y, 6, 1);
    return DateTime(y, 9, 1);
  }

  DateTime get seasonStart {
    final cur = _seasonStartOf(today);
    return DateTime(cur.year, cur.month + seasonOffset.value * 3, 1);
  }

  DateTime get seasonEnd {
    final s = seasonStart;
    var m = s.month + 2;
    var y = s.year;
    while (m > 12) {
      m -= 12;
      y += 1;
    }
    return DateTime(y, m, DateTime(y, m + 1, 0).day);
  }

  List<DateTime> get days {
    final loBound = DateTime(today.year, today.month, today.day - 1);
    final hiBound = DateTime(today.year, today.month, today.day + 5);
    var lo = seasonStart.isAfter(loBound) ? seasonStart : loBound;
    var hi = seasonEnd.isBefore(hiBound) ? seasonEnd : hiBound;
    final out = <DateTime>[];
    while (!lo.isAfter(hi)) {
      out.add(dayOf(lo));
      lo = DateTime(lo.year, lo.month, lo.day + 1);
    }
    return out;
  }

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
    final d = days;
    if (d.isEmpty) return const [];
    final i = day.value.clamp(0, d.length - 1).toInt();
    final selected = d[i];
    return [
      for (final e in entries)
        if (dayOf(e.airingAt) == selected && _shown(e)) e,
    ];
  }

  void _setDayToToday() {
    final d = days;
    final idx = d.indexWhere((x) => x == today);
    day.value = idx >= 0 ? idx : (d.isEmpty ? 0 : d.length - 1);
  }

  DiscordPresence get presence =>
      DiscordPresence.browsing(getString.calendarTitle);

  @override
  void onInit() {
    _setDayToToday();
    unawaited(load());
  }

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
