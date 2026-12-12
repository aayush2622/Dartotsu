import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../Api/Discord/DiscordPresence.dart';
import '../../Core/Services/MediaService.dart';
import '../../Core/State/State.dart';
import '../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../Utils/Function.dart';
import '../../Utils/Functions/CopyToClip.dart';
import '../../Utils/Functions/SnackBar.dart';
import '../../Widgets/Components/AlertDialogBuilder.dart';
import '../../Widgets/Components/PagedList.dart';
import '../../Widgets/Components/ScreenState.dart';
import '../Feed/FeedNavigation.dart';
import 'Components/ForumComposer.dart';
import 'SocialNavigation.dart';

class ForumThreadState extends ScreenState {
  final MediaService service;
  final String id;
  final ForumThread? seed;

  ForumThreadState(this.service, this.id, this.seed);

  SocialScreenView get view => service.socialView!;

  late final thread = Live<ForumThread?>(seed);
  final version = Trigger();
  late final comments = PagedList<ForumComment>(
    tag: 'ForumThreadState',
    idOf: (c) => c.id,
    fetch: (page) async {
      final result = await view.forumThread(id, page: page);
      final loaded = result.thread;
      if (loaded != null) thread.value = loaded;
      return (items: result.comments.items, hasNext: result.comments.hasNext);
    },
  );

  DiscordPresence get presence =>
      DiscordPresence.browsing('Reading a forum thread');

  bool get mine => thread.value?.user?.id == view.currentUserId;

  @override
  void onInit() => unawaited(comments.load(reset: true));

  bool onScroll(ScrollNotification n) {
    if (n.metrics.axis == Axis.vertical &&
        n.metrics.extentAfter < 600 &&
        comments.hasNext.value &&
        !comments.loading.value &&
        !comments.failed.value) {
      unawaited(comments.load());
    }
    return false;
  }

  Future<void> refresh() => comments.load(reset: true);

  Future<void> like() async {
    final current = thread.value;
    if (current == null) return;
    if (!view.canInteract) return snackString(getString.logInToLike);
    final was = current.isLiked;
    current.isLiked = !was;
    current.likeCount += was ? -1 : 1;
    version.fire();
    unawaited(HapticFeedback.selectionClick());
    final ok = await view.toggleForumLike(current.id);
    if (!mounted) return;
    if (!ok) {
      current.isLiked = was;
      current.likeCount += was ? 1 : -1;
      version.fire();
      snackString(getString.failedToLike);
    }
  }

  Future<void> subscribe() async {
    final current = thread.value;
    if (current == null) return;
    if (!view.canInteract) return snackString(getString.forumSignIn);
    final next = !current.isSubscribed;
    final ok = await view.toggleForumSubscription(current.id, next);
    if (!mounted) return;
    if (!ok) return snackString(getString.failedToUpdateSubscription);
    current.isSubscribed = next;
    version.fire();
    snackString(next ? getString.subscribed : getString.unsubscribed);
  }

  Future<void> reply({ForumComment? parent}) async {
    final current = thread.value;
    if (current == null || current.isLocked) return;
    if (!view.canInteract) return snackString(getString.forumSignIn);
    final id = await showForumComposer(
      context,
      view,
      threadId: current.id,
      parentId: parent?.id,
      parentName: parent?.user?.name,
    );
    if (!mounted || id == null) return;
    unawaited(refresh());
  }

  Future<void> edit() async {
    final current = thread.value;
    if (current == null) return;
    final id = await showForumComposer(context, view, edit: current);
    if (!mounted || id == null) return;
    unawaited(refresh());
  }

  Future<void> delete() async {
    final confirmed = await AlertDialogBuilder(context)
        .setTitle(getString.forumDeleteThread)
        .setMessage(getString.cantBeUndone)
        .confirm(getString.delete, getString.cancel);
    if (!confirmed) return;
    final ok = await view.deleteForumThread(id);
    if (!mounted) return;
    if (!ok) return snackString(getString.failedToDelete);
    snackString(getString.forumDeleted);
    pop();
  }

  void browser() {
    final url = thread.value?.siteUrl;
    if (url != null) unawaited(openLinkInBrowser(url));
  }

  void copy() {
    final url = thread.value?.siteUrl;
    if (url != null) copyToClipboard(url, message: getString.linkCopied);
  }

  Future<void> openMedia(ForumMedia media) async {
    final host = context;
    final loaded = await service.getQueries?.getMedia(media.id);
    if (!host.mounted) return;
    if (loaded == null) return snackString(getString.couldNotOpenTitle);
    openDetail(host, service, loaded);
  }

  Future<void> openLink(String url) => openAppLink(context, service, url);

  void openAuthor() {
    final user = thread.value?.user;
    if (user == null) return;
    openProfile(context, service, id: user.id, user: user);
  }
}
