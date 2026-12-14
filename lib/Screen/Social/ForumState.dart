import '../../Logger.dart';

import 'dart:async';

import 'package:flutter/material.dart';

import '../../Core/Services/MediaService.dart';
import '../../Core/State/State.dart';
import '../../Utils/Functions/SnackBar.dart';
import '../../Widgets/Components/PagedList.dart';
import '../../Widgets/Components/ScreenState.dart';
import '../../Core/ThemeManager/LanguageSwitcher.dart';
import '../Feed/FeedNavigation.dart';
import '../Login/LoginScreen.dart';
import '../../Utils/Functions/NavigateToScreen.dart';
import 'Components/ForumComposer.dart';
import 'SocialNavigation.dart';
import '../../Api/Discord/DiscordPresence.dart';

class ForumState extends ScreenState with PagedFields<ForumThread> {
  final MediaService service;

  ForumState(this.service);

  SocialScreenView get view => service.socialView!;

  final controller = TextEditingController();
  final feed = ForumFeed.recent.live;
  final category = Live<int?>(null);
  final overview = Live<ForumOverview?>(null);
  final overviewLoading = false.live;
  final overviewFailed = false.live;
  Timer? _debounce;
  ForumFeed _beforeSearch = ForumFeed.recent;
  bool _setting = false;

  DiscordPresence get presence => DiscordPresence.browsing('Reading the forum');

  bool get searching =>
      feed.value == ForumFeed.search || controller.text.trim().isNotEmpty;

  bool get signedOutSubscribed =>
      feed.value == ForumFeed.subscribed && !service.isLoggedIn;

  @override
  late final list = PagedList<ForumThread>(
    tag: 'ForumState',
    idOf: (t) => t.id,
    fetch: (page) async {
      if (signedOutSubscribed ||
          (feed.value == ForumFeed.search && controller.text.trim().isEmpty)) {
        return (items: <ForumThread>[], hasNext: false);
      }
      final result = await view.forumThreads(
        feed: feed.value,
        categoryId: category.value,
        search: controller.text,
        page: page,
      );
      return (items: result.items, hasNext: result.hasNext);
    },
  );

  static final placeholder = ForumThread(
    id: '0',
    title: 'Loading a forum thread title',
    body: 'A short preview of the thread so the skeleton has two lines.',
    user: UserBrief(id: '0', name: 'Username'),
    replyUser: UserBrief(id: '1', name: 'Someone'),
    replyCount: 12,
    viewCount: 340,
    createdAt: 1,
    repliedAt: 1,
    categories: const [ForumCategory(1, 'Anime')],
    media: const [ForumMedia(id: '1', title: 'A title', anime: true)],
  );

  @override
  void onInit() => unawaited(load(reset: true));

  @override
  void onClose() {
    _debounce?.cancel();
    controller.dispose();
  }

  Future<void> loadOverview() async {
    overviewLoading.value = true;
    overviewFailed.value = false;
    try {
      overview.value = await view.forumOverview();
    } catch (e, st) {
      logError('ForumState', e, st);
      overviewFailed.value = true;
    } finally {
      overviewLoading.value = false;
    }
  }

  void _clearSearch() {
    if (controller.text.isEmpty) return;
    _setting = true;
    controller.clear();
    _setting = false;
  }

  void setFeed(ForumFeed next) {
    if (next == feed.value && controller.text.isEmpty) {
      if (next == ForumFeed.overview) unawaited(loadOverview());
      return;
    }
    if (next != ForumFeed.search) _clearSearch();
    feed.value = next;
    if (next == ForumFeed.overview) {
      category.value = null;
      unawaited(loadOverview());
      return;
    }
    unawaited(load(reset: true));
  }

  void viewRelease() {
    _clearSearch();
    category.value = forumReleaseCategoryId;
    if (feed.value == ForumFeed.overview || feed.value == ForumFeed.search) {
      feed.value = ForumFeed.recent;
    }
    unawaited(load(reset: true));
  }

  void setCategory(int? id) {
    final next = category.value == id ? null : id;
    category.value = next;
    if (next == null && feed.value == ForumFeed.overview) return;
    if (feed.value == ForumFeed.overview) feed.value = ForumFeed.recent;
    unawaited(load(reset: true));
  }

  void onTerm(String _) {
    if (_setting) return;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 450), () {
      final text = controller.text.trim();
      if (text.isEmpty) {
        if (feed.value == ForumFeed.search) feed.value = _beforeSearch;
      } else if (feed.value != ForumFeed.search) {
        _beforeSearch = feed.value == ForumFeed.overview
            ? ForumFeed.recent
            : feed.value;
        feed.value = ForumFeed.search;
      }
      if (feed.value == ForumFeed.overview) {
        unawaited(loadOverview());
      } else {
        unawaited(load(reset: true));
      }
    });
  }

  Future<void> refresh() {
    if (feed.value == ForumFeed.overview) return loadOverview();
    return load(reset: true);
  }

  bool onScroll(ScrollNotification n) {
    if (feed.value == ForumFeed.overview) return false;
    if (n.metrics.axis == Axis.vertical &&
        n.metrics.extentAfter < 600 &&
        hasNext.value &&
        !loading.value &&
        !failed.value) {
      unawaited(load());
    }
    return false;
  }

  void open(ForumThread thread) =>
      openForumThread(context, service, thread.id, seed: thread);

  void openUser(UserBrief user) =>
      openProfile(context, service, id: user.id, user: user);

  Future<void> openMedia(ForumMedia media) async {
    final host = context;
    final loaded = await service.getQueries?.getMedia(media.id);
    if (!host.mounted) return;
    if (loaded == null) {
      snackString(getString.couldNotOpenTitle);
      return;
    }
    openDetail(host, service, loaded);
  }

  Future<void> create() async {
    if (!service.isLoggedIn) {
      snackString(getString.forumSignIn);
      return;
    }
    final host = context;
    final id = await showForumComposer(host, view);
    if (!host.mounted || id == null) return;
    openForumThread(host, service, id);
    unawaited(refresh());
  }

  void signIn() => navigateToPage(context, const LoginScreen());
}
