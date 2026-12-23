import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../Core/Services/MediaService.dart';
import '../../Core/Services/Model/Media.dart';
import '../../Widgets/Components/PagedList.dart';
import '../../Widgets/Components/ScreenState.dart';
import 'SocialNavigation.dart';

class MediaThreadsState extends ScreenState with PagedFields<ForumThread> {
  final MediaService service;
  final Media media;

  MediaThreadsState(
    this.service,
    this.media, {
    List<ForumThread> initial = const [],
  }) {
    if (initial.isEmpty) return;
    items.addAll(initial);
    first.value = false;
  }

  SocialScreenView get view => service.socialView!;

  @override
  late final list = PagedList<ForumThread>(
    tag: 'MediaThreads',
    idOf: (thread) => thread.id,
    fetch: (page) async {
      final result = await view.mediaThreads(media.id, page: page);
      return (items: result.items, hasNext: result.hasNext);
    },
  );

  @override
  void onInit() => unawaited(load());

  Future<void> refresh() => load(reset: true);

  bool onScroll(ScrollNotification n) {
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

  Future<void> openMedia(ForumMedia tagged) =>
      openForumMedia(context, service, tagged);

  void openCategory(ForumCategory category) =>
      openForum(context, service, categoryId: category.id);

  Future<void> create() async {
    final id = await createMediaThread(context, service, media);
    if (!mounted || id == null) return;
    await load(reset: true);
  }
}
