import 'dart:async';

import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../Api/Discord/DiscordPresence.dart';
import '../../Core/Services/MediaService.dart';
import '../../Core/Services/Model/Media.dart';
import '../../Core/State/State.dart';
import '../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../Utils/Animation/WidgetAnimations.dart';
import '../../Utils/Extensions/ContextExtensions.dart';
import '../../Utils/Extensions/Responsive.dart';
import '../../Widgets/Components/AppBars.dart';
import '../../Widgets/Components/BaseScreen.dart';
import '../../Widgets/Components/EmptyState.dart';
import '../../Widgets/Components/ScreenState.dart';
import '../../Widgets/Components/ScrollConfig.dart';
import 'Components/ForumCard.dart';
import 'ForumState.dart';
import 'MediaThreadsState.dart';

class MediaThreadsScreen extends StatefulWidget {
  final MediaService service;
  final Media media;
  final List<ForumThread> initial;

  const MediaThreadsScreen({
    super.key,
    required this.service,
    required this.media,
    this.initial = const [],
  });

  @override
  State<MediaThreadsScreen> createState() => _MediaThreadsScreenState();
}

class _MediaThreadsScreenState extends BaseScreen<MediaThreadsScreen>
    with ScreenStateHost<MediaThreadsScreen, MediaThreadsState> {
  @override
  MediaThreadsState buildState() =>
      MediaThreadsState(widget.service, widget.media, initial: widget.initial);

  @override
  DiscordPresence? get presence =>
      DiscordPresence.browsing('Reading forum threads');

  @override
  Widget buildContent(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppScreenBar(
        title: getString.forumThreads,
        actions: [
          IconButton(
            tooltip: getString.forumCreate,
            icon: const Icon(Icons.add_rounded),
            onPressed: () => unawaited(state.create()),
          ),
        ],
      ),
      body: Watch(() => _body(context)),
    );
  }

  Widget _body(BuildContext context) {
    final scheme = context.colorScheme;
    final skeleton = state.first.value && state.loading.value;
    final items = state.items.toList();
    if (state.failed.value && items.isEmpty) {
      return EmptyState(
        icon: Icons.cloud_off_rounded,
        failed: true,
        title: getString.forumCouldntLoad,
        actionLabel: getString.retry,
        onAction: () => unawaited(state.load(reset: true)),
      );
    }
    if (!skeleton && items.isEmpty && !state.loading.value) {
      return EmptyState(
        icon: Icons.article_outlined,
        title: getString.forumEmpty,
        actionLabel: getString.forumCreate,
        onAction: () => unawaited(state.create()),
      );
    }
    return RefreshIndicator(
      onRefresh: state.refresh,
      child: NotificationListener<ScrollNotification>(
        onNotification: state.onScroll,
        child: ScrollConfig(
          context,
          child: Skeletonizer(
            enabled: skeleton,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsetsDirectional.fromSTEB(
                Dimens.pagePad,
                Dimens.gapSm,
                Dimens.pagePad,
                120,
              ),
              itemCount: skeleton
                  ? 6
                  : items.length + (state.loading.value ? 1 : 0),
              itemBuilder: (context, i) {
                if (skeleton) {
                  return ForumCard(thread: ForumState.placeholder);
                }
                if (i >= items.length) {
                  return Padding(
                    padding: EdgeInsets.all(Dimens.pagePad),
                    child: Center(
                      child: CircularProgressIndicator(color: scheme.primary),
                    ),
                  );
                }
                return _card(items[i]).animateDropIn();
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _card(ForumThread thread) {
    final user = thread.replyUser ?? thread.user;
    return ForumCard(
      key: ValueKey(thread.id),
      thread: thread,
      hideMediaId: widget.media.id,
      onTap: () => state.open(thread),
      onUser: user == null ? null : () => state.openUser(user),
      onCategory: state.openCategory,
      onMedia: state.openMedia,
    );
  }
}
