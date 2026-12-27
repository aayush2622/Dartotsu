import 'dart:async';

import 'package:flutter/material.dart';

import '../../Core/Services/MediaService.dart';
import '../../Core/Services/Model/Media.dart';
import '../../Utils/Function.dart';
import '../../Utils/Functions/NavigateToScreen.dart';
import '../../Utils/Functions/SnackBar.dart';
import '../../Widgets/Components/NotImplemented.dart';
import '../Detail/Components/MediaForumState.dart';
import '../Feed/FeedNavigation.dart';
import 'ActivityFeedScreen.dart';
import 'FollowScreen.dart';
import 'Components/ForumComposer.dart';
import 'ForumScreen.dart';
import 'ForumThreadScreen.dart';
import 'MediaThreadsScreen.dart';
import 'GroupScreen.dart';
import 'InboxScreen.dart';
import 'ProfileScreen.dart';
import '../../Core/ThemeManager/LanguageSwitcher.dart';

void navigateToList(BuildContext context, Widget screen) =>
    navigateToPage(context, screen);

void openProfile(
  BuildContext context,
  MediaService service, {
  String? id,
  String? name,
  UserBrief? user,
  int tab = 0,
  Object? heroTag,
}) => unawaited(
  pushProfile(
    context,
    service,
    id: id,
    name: name,
    user: user,
    tab: tab,
    heroTag: heroTag,
  ),
);

Future<void> pushProfile(
  BuildContext context,
  MediaService service, {
  String? id,
  String? name,
  UserBrief? user,
  int tab = 0,
  Object? heroTag,
}) {
  if (service.socialView == null) {
    return navigateToPage(
      context,
      NotImplemented(service: service.name, area: 'Profiles'),
    );
  }
  return navigateToPage(
    context,
    ProfileScreen(
      service: service,
      id: id ?? user?.id,
      name: name ?? user?.name,
      seed: user,
      initialTab: tab,
      heroTag: heroTag,
    ),
    hero: heroTag != null,
  );
}

void openFollows(
  BuildContext context,
  MediaService service,
  String userId, {
  required bool followers,
  String? title,
}) {
  if (service.socialView == null) return;
  navigateToPage(
    context,
    FollowScreen(
      service: service,
      userId: userId,
      followers: followers,
      userName: title,
    ),
  );
}

void openInbox(BuildContext context, MediaService service) {
  if (service.socialView == null) return;
  navigateToPage(context, InboxScreen(service: service));
}

void openActivityFeed(
  BuildContext context,
  MediaService service, {
  String? activityId,
}) {
  if (service.socialView == null) {
    navigateToPage(
      context,
      NotImplemented(service: service.name, area: 'Activity'),
    );
    return;
  }
  navigateToPage(
    context,
    ActivityFeedScreen(service: service, activityId: activityId),
  );
}

Future<void> openAppLink(
  BuildContext context,
  MediaService service,
  String url, {
  AppLink? link,
}) async {
  link ??= service.socialView?.parseLink(url);
  if (link == null) return openLinkInBrowser(url);
  switch (link.kind) {
    case AppLinkKind.anime:
    case AppLinkKind.manga:
      final media = await service.getQueries?.getMedia(link.value);
      if (!context.mounted) return;
      if (media == null) return snackString(getString.couldNotOpenTitle);
      openDetail(context, service, media);
    case AppLinkKind.user:
      openProfile(
        context,
        service,
        id: int.tryParse(link.value) == null ? null : link.value,
        name: int.tryParse(link.value) == null ? link.value : null,
      );
    case AppLinkKind.character:
      openEntity(context, service, EntityKind.character, link.value);
    case AppLinkKind.staff:
      openEntity(context, service, EntityKind.staff, link.value);
    case AppLinkKind.studio:
      openEntity(context, service, EntityKind.studio, link.value);
    case AppLinkKind.activity:
      openActivityFeed(context, service, activityId: link.value);
    case AppLinkKind.group:
      openGroup(context, service, link.value);
    case AppLinkKind.thread:
      openForumThread(context, service, link.value);
  }
}

void openForum(BuildContext context, MediaService service, {int? categoryId}) {
  if (service.socialView?.hasForum != true) return;
  navigateToPage(
    context,
    ForumScreen(service: service, categoryId: categoryId),
  );
}

Future<void> openMediaThreads(
  BuildContext context,
  MediaService service,
  Media media, {
  List<ForumThread> initial = const [],
}) async {
  if (service.socialView?.hasForum != true) return;
  await navigateToPage(
    context,
    MediaThreadsScreen(service: service, media: media, initial: initial),
  );
}

Future<String?> createMediaThread(
  BuildContext context,
  MediaService service,
  Media media,
) async {
  final view = service.socialView;
  if (view == null || !view.hasForum) return null;
  if (!service.isLoggedIn) {
    snackString(getString.forumSignIn);
    return null;
  }
  final category = _forumCategoryId(view, media);
  final id = await showForumComposer(
    context,
    view,
    media: ForumMedia(
      id: media.id,
      title: media.mainName,
      anime: media.isAnime,
    ),
    initialCategories: [?category],
  );
  if (id == null) return null;
  MediaForumState.forget(service, media);
  if (!context.mounted) return null;
  await navigateToPage(context, ForumThreadScreen(service: service, id: id));
  return id;
}

int? _forumCategoryId(SocialScreenView view, Media media) =>
    _categoryId(view, _forumCategoryName(media));

int? _categoryId(SocialScreenView view, String name) {
  for (final c in view.forumCategories) {
    if (c.postable && c.name.toLowerCase() == name) return c.id;
  }
  return null;
}

String _forumCategoryName(Media media) {
  if (media.isAnime) return 'anime';
  final format = media.format?.toLowerCase() ?? '';
  if (format.contains('novel')) return 'light novels';
  return 'manga';
}

void openForumThread(
  BuildContext context,
  MediaService service,
  String id, {
  ForumThread? seed,
}) {
  if (service.socialView?.hasForum != true) return;
  navigateToPage(
    context,
    ForumThreadScreen(service: service, id: id, seed: seed),
  );
}

Future<void> openForumMedia(
  BuildContext context,
  MediaService service,
  ForumMedia media,
) async {
  final loaded = await service.getQueries?.getMedia(media.id);
  if (!context.mounted) return;
  if (loaded == null) return snackString(getString.couldNotOpenTitle);
  openDetail(context, service, loaded);
}

void openGroup(
  BuildContext context,
  MediaService service,
  String idOrSlug, {
  SocialGroup? seed,
}) {
  if (service.socialView == null) return;
  navigateToPage(
    context,
    GroupScreen(service: service, idOrSlug: idOrSlug, seed: seed),
  );
}
