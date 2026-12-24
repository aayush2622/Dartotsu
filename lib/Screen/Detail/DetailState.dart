import '../../Core/Device/TvMode.dart';
import '../../Utils/Nav/FocusReturn.dart';
import '../../Core/SourceAlerts/SourceSubscriptions.dart';
import '../../Core/Offline/OfflineMode.dart';
import '../../Core/Downloads/DownloadEngine.dart';
import '../../Core/Downloads/DownloadSnapshots.dart';
import 'DetailWidgets.dart';
import '../../Core/Offline/PendingWrites.dart';

import 'dart:async';
import 'dart:math' as math;

import 'Watch/Data/Media/MediaRecord.dart';
import 'Watch/Data/Media/ResumeStore.dart';
import '../../Utils/Animation/WidgetAnimations.dart';

import 'package:flutter/material.dart';

import '../../Logger.dart';

import '../../Api/Discord/DiscordPresence.dart';
import '../../Core/Services/MediaService.dart';
import '../../Core/Services/Model/Author.dart';
import '../../Core/Services/Model/Character.dart';
import '../../Core/Services/Model/Media.dart';
import '../../Core/Services/Screens/DetailCache.dart';
import '../../Core/State/State.dart';
import '../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../Core/ThemeManager/ThemeController.dart';
import '../../Utils/Extensions/ContextExtensions.dart';
import '../../Utils/Nav/KeyboardMode.dart';
import '../../Utils/Functions/NavigateToScreen.dart';
import '../../Utils/Functions/WidgetRect.dart';
import '../../Widgets/Components/TvCanvas.dart';
import '../../Utils/Nav/DpadNav.dart';
import '../../Widgets/Components/ScreenState.dart';
import '../Feed/FeedNavigation.dart';
import 'Components/DetailHeader.dart';
import 'DetailScreen.dart';
import 'ListEditorSheet.dart';

class DetailState extends ScreenState {
  final Media media;
  final DetailScreenView view;
  final Mutations? mutations;
  final String? heroTag;
  final int? commentId;

  DetailState({
    required this.media,
    required this.view,
    this.mutations,
    this.heroTag,
    this.commentId,
  });

  late final DetailHost host = DetailHost(
    service: view.service,
    media: media,
    loading: true.live,
    heroTag: heroTag,
    open: open,
    search: search,
    filter: filter,
    refresh: () => load(force: true),
  );
  Disposer? _coverSub;
  Disposer? _sessionSub;
  final widgets = <ScreenWidget>[].liveList;
  final ready = false.live;
  final favouriteBusy = false.live;
  late final tab = _initialTab().live;
  late final visited = <int>[0, tab.value].liveList;

  int _initialTab() {
    if (commentId != null) return 2;
    final saved = MediaRecords.of(view.service, media).tab;
    if (saved == 2 && find<OfflineMode>().isOffline.value) return 0;
    return saved.clamp(0, 2);
  }

  void selectTab(int index) {
    if (!visited.contains(index)) visited.add(index);
    tab.value = index;
    MediaRecords.of(view.service, media).tab = index;
    MediaRecords.save(view.service, media);
  }

  final error = Live<String?>(null);
  bool _focusedOnce = false;
  final scroll = ScrollController();
  Timer? _snapTimer;
  final actionFocus = FocusNode();
  final _lanes = <GlobalKey<DpadRegionState>>[];
  final navLane = GlobalKey<DpadRegionState>();

  /// What each tab holds, in TV mode: a tab that is not shown gets no focus.
  final tabFocus = List.generate(3, (_) => FocusNode());

  GlobalKey<DpadRegionState> lane(int i) {
    while (_lanes.length <= i) {
      _lanes.add(GlobalKey<DpadRegionState>());
    }
    return _lanes[i];
  }

  DpadEdgeBehavior get horizontalEdge =>
      context.isPhone ? DpadEdgeBehavior.stop : DpadEdgeBehavior.leave;

  void laneEdge(int from, TraversalDirection direction) {
    final step = switch (direction) {
      TraversalDirection.up => -1,
      TraversalDirection.down => 1,
      _ => 0,
    };
    if (step == 0) return;
    for (var i = from + step; i >= 0 && i < _lanes.length; i += step) {
      final nodes = _lanes[i].currentState?.focusNodes;
      if (nodes != null && nodes.any((_) => true)) {
        DpadLane.focusFirst(_lanes[i]);
        return;
      }
    }
    if (isTvMode && from < 2 && direction == TraversalDirection.down) {
      // Below the header, Watch and Comments have no lanes of their own.
      final first = FocusReturn.topmost(tabFocus[tab.value]);
      if (first != null) return first.requestFocus();
    }
    if (direction == TraversalDirection.down && context.isPhone) {
      DpadLane.focusFirst(navLane);
    }
  }

  String get cacheKey => '${view.service.id}/${media.id}';

  bool get isAnime => host.media.value.anime != null;

  String? get glassImage => host.media.value.banner ?? host.media.value.cover;

  DiscordPresence get presence => DiscordPresence.viewing(media);

  @override
  void onInit() {
    FocusManager.instance.addListener(_keepFocusVisible);
    scroll.addListener(_scheduleSnap);
    final theme = find<ThemeController>();
    theme.cover
      ..set(this, host.media.value.cover)
      ..track(this, context);
    _coverSub = onChange(host.media, (m) => theme.cover.set(this, m.cover));
    _sessionSub = onChange(ResumeStore.sessionTick, (_) {
      if (ResumeStore.sessionKey == '${view.service.id}/${media.id}') {
        unawaited(load(force: true));
      }
    });
    unawaited(load());
  }

  @override
  void onClose() {
    _coverSub?.dispose();
    _sessionSub?.dispose();
    find<ThemeController>().cover.clear(this);
    FocusManager.instance.removeListener(_keepFocusVisible);
    _snapTimer?.cancel();
    scroll.dispose();
    actionFocus.dispose();
    for (final node in tabFocus) {
      node.dispose();
    }
  }

  void _keepFocusVisible() {
    if (!mounted || !usingKeyboard || !scroll.hasClients) return;
    final ctx = FocusManager.instance.primaryFocus?.context;
    if (ctx == null || !ctx.mounted) return;
    if (Scrollable.maybeOf(ctx)?.position != scroll.position) return;
    if (DetailHeaderScope.contains(ctx)) return;
    final box = ctx.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return;
    final rect = rectInApp(box);
    final padding = MediaQuery.paddingOf(context);
    final topInset = math.max(padding.top, tvOverscan.top) + 56 + 12;
    final bottomInset = context.isPhone
        ? 110.0 + padding.bottom
        : 24.0 + tvOverscan.bottom;
    final limit = MediaQuery.sizeOf(context).height - bottomInset;
    var delta = 0.0;
    if (rect.top < topInset) {
      delta = rect.top - topInset;
    } else if (rect.bottom > limit) {
      delta = rect.bottom - limit;
    }
    if (delta == 0) return;
    final pos = scroll.position;
    unawaited(
      scroll.animateTo(
        (pos.pixels + delta).clamp(pos.minScrollExtent, pos.maxScrollExtent),
        duration: animDuration(180),
        curve: Curves.easeOut,
      ),
    );
  }

  int _loadRun = 0;

  Future<void> load({bool force = false}) async {
    final run = ++_loadRun;
    var stale = false;
    final cached = force ? null : DetailCache.get(cacheKey);
    host.cached = cached != null;
    if (cached != null) host.update(cached);
    host.loading.value = cached == null;
    if (cached == null && widgets.isEmpty) ready.value = false;
    var failed = false;
    error.value = null;
    if (find<OfflineMode>().isOffline.value) {
      final snapshot = await DownloadSnapshots.read(
        view.service.id,
        host.media.value.id,
      );
      if (snapshot != null) {
        host.update(snapshot.media);
        find<PendingWrites>().overlay(view.service.id, host.media.value);
        widgets.value = defaultDetailWidgets(host);
        host.loading.value = false;
        ready.value = true;
        return;
      }
    }
    try {
      await for (final list in view.screenStream(host)) {
        if (run != _loadRun) {
          stale = true;
          break;
        }
        widgets.value = list;
      }
    } catch (e) {
      failed = true;
      if (run == _loadRun) error.value = e.toString();
    } finally {
      if (!stale && run == _loadRun) _finishLoad(failed);
    }
  }

  void _finishLoad(bool failed) {
    if (!failed) {
      final pending = find<PendingWrites>();
      if (pending.of(view.service.id, host.media.value.id) != null) {
        pending.overlay(view.service.id, host.media.value);
        host.media.refresh();
      }
      final downloads = find<DownloadEngine>();
      if (downloads.hasDownloads(view.service.id, host.media.value.id)) {
        unawaited(downloads.refreshSnapshot(view.service.id, host.media.value));
      }
      DetailCache.put(cacheKey, host.media.value);
      find<SourceSubscriptions>().noteMedia(view.service, host.media.value);
      unawaited(_loadFavourite());
      ResumeStore.noteProgress(
        view.service,
        host.media.value,
        host.media.value.userProgress,
      );
    }
    host.loading.value = false;
    ready.value = true;
    if (usingKeyboard && !_focusedOnce) {
      _focusedOnce = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && actionFocus.canRequestFocus) {
          actionFocus.requestFocus();
        }
      });
    }
  }

  void search(String query) => openSearch(
    context,
    view.service,
    type: isAnime ? MediaType.anime : MediaType.manga,
    query: query,
  );

  void filter({String? genre, String? tag}) => openSearch(
    context,
    view.service,
    type: isAnime ? MediaType.anime : MediaType.manga,
    genre: genre,
    tag: tag,
  );

  void open(Media next, String? tag) => navigateToPage(
    context,
    DetailScreen(media: next, view: view, mutations: mutations, heroTag: tag),
    hero: true,
  );

  void openCharacter(Character c) => openEntity(
    context,
    view.service,
    EntityKind.character,
    c.id,
    name: c.name,
    image: c.image,
  );

  void openStaff(Author s) => openEntity(
    context,
    view.service,
    EntityKind.staff,
    s.id,
    name: s.name,
    image: s.image,
  );

  void _scheduleSnap() {
    _snapTimer?.cancel();
    _snapTimer = Timer(const Duration(milliseconds: 140), _snapHeader);
  }

  void _snapHeader() {
    if (!mounted || !scroll.hasClients) return;
    final position = scroll.position;
    if (position.isScrollingNotifier.value) return _scheduleSnap();
    final range = detailHeaderCollapseRange();
    final pixels = position.pixels;
    if (pixels <= 0 || pixels >= range) return;
    unawaited(
      scroll.animateTo(
        pixels < range / 2 ? 0 : range,
        duration: animDuration(180),
        curve: Curves.easeOut,
      ),
    );
  }

  bool get canFavourite {
    final m = mutations;
    return m != null && m.canFavourite(host.media.value);
  }

  Future<void> _loadFavourite() async {
    final m = mutations;
    final media = host.media.value;
    if (m == null || !m.canFavourite(media)) return;
    try {
      final state = await m.isFavourite(media);
      if (mounted && media.isFav != state) {
        media.isFav = state;
        host.media.refresh();
      }
    } catch (e, st) {
      logError('Detail', e, st);
    }
  }

  Future<void> toggleFavourite() async {
    final m = mutations;
    final media = host.media.value;
    if (m == null || favouriteBusy.value) return;
    favouriteBusy.value = true;
    try {
      final next = await m.toggleFavourite(media);
      if (next != null) {
        media.isFav = next;
        DetailCache.put(cacheKey, media);
        host.media.refresh();
      }
    } finally {
      favouriteBusy.value = false;
    }
  }

  void editList() {
    final m = mutations;
    if (m == null) return;
    showListEditor(
      context,
      media: host.media.value,
      view: view.listEditor,
      mutations: m,
      onSaved: () => load(force: true),
    );
  }

  String listLabel(Media m) {
    final label = statusLabel(m.userStatus);
    final volumes = m.volumeFirst;
    final done = (volumes ? m.userVolume : m.userProgress) ?? 0;
    if (m.userStatus == null || m.userStatus == 'PLANNING' || done <= 0) {
      return label;
    }
    final total = volumes ? m.totalVolumes : m.totalUnits;
    return total == null || total <= 0
        ? '$label · $done'
        : '$label · $done/$total';
  }

  String statusLabel(String? status) => switch (status) {
    'CURRENT' => isAnime ? getString.watching : getString.reading,
    'PLANNING' => getString.planned,
    'COMPLETED' => getString.completed,
    'PAUSED' => getString.paused,
    'DROPPED' => getString.dropped,
    'REPEATING' => isAnime ? getString.rewatching : getString.rereading,
    'WONT' =>
      isAnime ? getString.animePlanetWontWatch : getString.animePlanetWontRead,
    _ => getString.addToList,
  };
}
