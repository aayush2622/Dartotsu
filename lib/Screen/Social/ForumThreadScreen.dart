import 'dart:async';

import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../Api/Discord/DiscordPresence.dart';
import '../../Core/Services/MediaService.dart';
import '../../Core/State/State.dart';
import '../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../Utils/Animation/WidgetAnimations.dart';
import '../../Utils/Extensions/ContextExtensions.dart';
import '../../Utils/Extensions/Responsive.dart';
import '../../Utils/Functions/TimeAgo.dart';
import '../../Utils/Nav/DpadNav.dart';
import '../../Widgets/Components/AniHtml.dart';
import '../../Widgets/Components/AppBars.dart';
import '../../Widgets/Components/BaseScreen.dart';
import '../../Widgets/Components/EmptyState.dart';
import '../../Widgets/Components/ScreenState.dart';
import '../../Widgets/Components/ScrollConfig.dart';
import '../../Widgets/Components/SectionCard.dart';
import '../../Widgets/Components/UserAvatar.dart';
import 'Components/AniMediaCard.dart';
import 'Components/ForumCard.dart';
import 'Components/ForumCommentTile.dart';
import 'ForumThreadState.dart';

class ForumThreadScreen extends StatefulWidget {
  final MediaService service;
  final String id;
  final ForumThread? seed;

  const ForumThreadScreen({
    super.key,
    required this.service,
    required this.id,
    this.seed,
  });

  @override
  State<ForumThreadScreen> createState() => _ForumThreadScreenState();
}

class _ForumThreadScreenState extends BaseScreen<ForumThreadScreen>
    with ScreenStateHost<ForumThreadScreen, ForumThreadState> {
  @override
  ForumThreadState buildState() =>
      ForumThreadState(widget.service, widget.id, widget.seed);

  @override
  DiscordPresence? get presence => state.presence;

  @override
  Widget buildContent(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppScreenBar(
        title: getString.forum,
        actions: [
          Watch(() {
            state.version.track();
            final thread = state.thread.value;
            return PopupMenuButton<String>(
              onSelected: _menu,
              itemBuilder: (_) => [
                if (state.mine)
                  _menuItem('edit', Icons.edit_rounded, getString.edit),
                if (state.mine)
                  _menuItem(
                    'delete',
                    Icons.delete_outline_rounded,
                    getString.delete,
                  ),
                if (widget.service.isLoggedIn)
                  _menuItem(
                    'subscribe',
                    thread?.isSubscribed == true
                        ? Icons.notifications_off_rounded
                        : Icons.notifications_none_rounded,
                    thread?.isSubscribed == true
                        ? getString.forumUnsubscribe
                        : getString.forumSubscribe,
                  ),
                if (thread?.siteUrl != null)
                  _menuItem(
                    'browser',
                    Icons.open_in_new_rounded,
                    getString.openInBrowser,
                  ),
                if (thread?.siteUrl != null)
                  _menuItem('copy', Icons.link_rounded, getString.copyLink),
              ],
            );
          }),
        ],
      ),
      body: Watch(() => _body(context)),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Watch(() {
        state.version.track();
        final thread = state.thread.value;
        if (thread == null || thread.isLocked) return const SizedBox.shrink();
        return FilledButton.icon(
          onPressed: () => unawaited(state.reply()),
          icon: const Icon(Icons.reply_rounded),
          label: Text(getString.reply),
        );
      }),
    );
  }

  PopupMenuItem<String> _menuItem(String value, IconData icon, String label) =>
      PopupMenuItem(
        value: value,
        child: Row(
          children: [
            Icon(icon, size: 20),
            SizedBox(width: Dimens.gap),
            Flexible(
              child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
      );

  void _menu(String value) {
    switch (value) {
      case 'edit':
        unawaited(state.edit());
      case 'delete':
        unawaited(state.delete());
      case 'subscribe':
        unawaited(state.subscribe());
      case 'browser':
        state.browser();
      case 'copy':
        state.copy();
    }
  }

  Widget _body(BuildContext context) {
    state.version.track();
    final thread = state.thread.value;
    final loading = thread == null && state.comments.first.value;
    final failed = state.comments.failed.value && thread == null;
    if (failed) {
      return EmptyState(
        icon: Icons.cloud_off_rounded,
        failed: true,
        title: getString.forumCouldntLoad,
        actionLabel: getString.retry,
        onAction: state.refresh,
      );
    }
    final shown = thread ?? ForumThread(id: widget.id, title: getString.forum);
    final items = state.comments.items.toList();
    final locked = shown.isLocked;
    return Column(
      children: [
        Expanded(
          child: RefreshIndicator(
            onRefresh: state.refresh,
            child: NotificationListener<ScrollNotification>(
              onNotification: state.onScroll,
              child: ScrollConfig(
                context,
                child: Skeletonizer(
                  enabled: loading,
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    addAutomaticKeepAlives: false,
                    addRepaintBoundaries: true,
                    padding: EdgeInsetsDirectional.fromSTEB(
                      Dimens.pagePad,
                      Dimens.gapSm,
                      Dimens.pagePad,
                      thread != null && !locked ? 120 : Dimens.gap,
                    ),
                    itemCount: _rowCount(items.length, loading),
                    itemBuilder: (context, i) =>
                        _row(context, shown, items, locked, loading, i),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (thread != null && locked) _lockedBar(context),
      ],
    );
  }

  int _rowCount(int comments, bool loading) {
    final empty = comments == 0 && !state.comments.loading.value && !loading;
    final tail = state.comments.loading.value && !loading;
    return 1 + (empty ? 1 : comments) + (tail ? 1 : 0);
  }

  Widget _row(
    BuildContext context,
    ForumThread shown,
    List<ForumComment> items,
    bool locked,
    bool loading,
    int i,
  ) {
    if (i == 0) {
      final header = _header(context, shown);
      return Padding(
        padding: EdgeInsets.only(bottom: Dimens.gap),
        child: loading ? header : header.animateDropIn(),
      );
    }
    final at = i - 1;
    if (at >= items.length) {
      if (items.isEmpty && !state.comments.loading.value) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: Dimens.gapLg),
          child: Text(
            getString.forumNoComments,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        );
      }
      return Padding(
        padding: EdgeInsets.all(Dimens.pagePad),
        child: Center(
          child: CircularProgressIndicator(color: context.colorScheme.primary),
        ),
      );
    }
    final comment = items[at];
    final tile = ForumCommentTile(
      service: widget.service,
      comment: comment,
      threadLocked: locked,
      onLink: state.openLink,
      onChanged: state.refresh,
      onReply: locked
          ? null
          : (comment) => unawaited(state.reply(parent: comment)),
    );
    return Padding(
      padding: EdgeInsets.only(bottom: Dimens.gap),
      child: loading ? tile : tile.animateDropIn(),
    );
  }

  Widget _header(BuildContext context, ForumThread thread) {
    final scheme = context.colorScheme;
    final author = thread.user;
    return SectionCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            thread.title,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: Dimens.gapSm),
          Row(
            children: [
              DpadTap(
                onTap: author == null ? null : state.openAuthor,
                child: UserAvatar(
                  url: author?.avatar,
                  name: author?.name ?? '',
                  size: 36,
                ),
              ),
              SizedBox(width: Dimens.gapSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      author?.name ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      timeAgo(thread.createdAt),
                      style: context.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              ForumCounts(views: thread.viewCount, replies: thread.replyCount),
            ],
          ),
          if (thread.categories.isNotEmpty || thread.media.isNotEmpty) ...[
            SizedBox(height: Dimens.gapSm),
            Wrap(
              spacing: Dimens.gapXs,
              runSpacing: Dimens.gapXs,
              children: [
                for (final c in thread.categories)
                  if (c.name.isNotEmpty)
                    ForumChip(
                      label: c.name,
                      background: forumCategoryColors(scheme, c.id).$1,
                      foreground: forumCategoryColors(scheme, c.id).$2,
                    ),
                for (final m in thread.media)
                  if (m.title.isNotEmpty)
                    ForumChip(
                      label: m.title,
                      background: forumMediaColors(scheme).$1,
                      foreground: forumMediaColors(scheme).$2,
                      onTap: () => state.openMedia(m),
                    ),
              ],
            ),
          ],
          if ((thread.html ?? '').trim().isNotEmpty) ...[
            SizedBox(height: Dimens.gap),
            AniHtml(
              html: thread.html!,
              onLink: state.openLink,
              linkCard: aniLinkCards(widget.service),
            ),
          ],
          Row(
            children: [
              IconButton(
                tooltip: getString.forumLike,
                onPressed: state.like,
                icon: Icon(
                  thread.isLiked
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: thread.isLiked
                      ? scheme.primary
                      : scheme.onSurfaceVariant,
                ),
              ),
              Text(
                '${thread.likeCount}',
                style: context.textTheme.labelMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              IconButton(
                tooltip: thread.isSubscribed
                    ? getString.forumUnsubscribe
                    : getString.forumSubscribe,
                onPressed: state.subscribe,
                icon: Icon(
                  thread.isSubscribed
                      ? Icons.notifications_active_rounded
                      : Icons.notifications_none_rounded,
                  color: thread.isSubscribed
                      ? scheme.primary
                      : scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _lockedBar(BuildContext context) {
    final scheme = context.colorScheme;
    return Material(
      color: scheme.surfaceContainer,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.all(Dimens.pagePad),
          child: Row(
            children: [
              Icon(Icons.lock_rounded, color: scheme.onSurfaceVariant),
              SizedBox(width: Dimens.gapSm),
              Expanded(
                child: Text(
                  getString.forumLocked,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
