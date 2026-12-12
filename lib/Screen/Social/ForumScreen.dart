import '../../Utils/Animation/WidgetAnimations.dart';

import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../Api/Discord/DiscordPresence.dart';

import '../../Core/Services/MediaService.dart';
import '../../Core/State/State.dart';
import '../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../Utils/Extensions/ContextExtensions.dart';
import '../../Utils/Extensions/Responsive.dart';
import '../../Utils/Nav/DpadLayers.dart';
import '../../Widgets/Components/AppBars.dart';
import '../../Widgets/Components/BaseScreen.dart';
import '../../Widgets/Components/EmptyState.dart';
import '../../Widgets/Components/ScreenState.dart';
import '../../Widgets/Components/ScrollConfig.dart';
import '../../Widgets/Components/SectionCard.dart';
import 'Components/ForumCard.dart';
import 'Components/ForumRail.dart';
import 'ForumState.dart';

class ForumScreen extends StatefulWidget {
  final MediaService service;

  const ForumScreen({super.key, required this.service});

  @override
  State<ForumScreen> createState() => _ForumScreenState();
}

class _ForumScreenState extends BaseScreen<ForumScreen>
    with ScreenStateHost<ForumScreen, ForumState> {
  @override
  ForumState buildState() => ForumState(widget.service);

  @override
  DiscordPresence? get presence => state.presence;

  @override
  Widget buildContent(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 840;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppScreenBar(
        title: getString.forum,
        actions: [
          if (!wide)
            IconButton(
              tooltip: getString.forumCreate,
              icon: const Icon(Icons.add_rounded),
              onPressed: state.create,
            ),
        ],
      ),
      body: wide ? _wide(context) : _narrow(context),
    );
  }

  Widget _wide(BuildContext context) {
    return Watch(
      () => Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 260,
            child: ForumRail(
              feed: state.feed.value,
              categoryId: state.category.value,
              categories: state.view.forumCategories,
              search: state.controller,
              onSearch: state.onTerm,
              onFeed: state.setFeed,
              onCategory: state.setCategory,
              onCreate: state.create,
              searching:
                  state.searching && state.feed.value == ForumFeed.search,
            ),
          ),
          Expanded(child: _feed(context)),
        ],
      ),
    );
  }

  Widget _narrow(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            Dimens.pagePad,
            Dimens.gapSm,
            Dimens.pagePad,
            Dimens.gapXs,
          ),
          child: TextField(
            controller: state.controller,
            onChanged: state.onTerm,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: getString.forumSearch,
              prefixIcon: const Icon(Icons.search_rounded),
            ),
          ),
        ),
        _chipRow(
          context,
          children: [
            for (final feed in ForumFeed.values)
              if (feed != ForumFeed.search) _feedChip(context, feed),
          ],
        ),
        _chipRow(
          context,
          children: [
            _categoryChip(context, null, getString.all),
            for (final c in state.view.forumCategories)
              _categoryChip(context, c.id, c.name),
          ],
        ),
        Expanded(child: _feed(context)),
      ],
    );
  }

  Widget _chipRow(BuildContext context, {required List<Widget> children}) {
    return SizedBox(
      height: 44,
      child: DpadRow(
        child: ScrollConfig(
          context,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: Dimens.pagePad),
            children: [
              for (final child in children)
                Padding(
                  padding: EdgeInsetsDirectional.only(end: Dimens.gapSm),
                  child: child,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _feedChip(BuildContext context, ForumFeed feed) {
    return Watch(
      () => FilterChip(
        label: Text(_feedLabel(feed)),
        selected: state.feed.value == feed && !state.searching,
        showCheckmark: false,
        onSelected: (_) => state.setFeed(feed),
      ),
    );
  }

  Widget _categoryChip(BuildContext context, int? id, String label) {
    return Watch(
      () => FilterChip(
        label: Text(label),
        selected: state.category.value == id,
        showCheckmark: false,
        onSelected: (_) => state.setCategory(id),
      ),
    );
  }

  String _feedLabel(ForumFeed feed) => switch (feed) {
    ForumFeed.overview => getString.forumOverview,
    ForumFeed.recent => getString.forumRecent,
    ForumFeed.newest => getString.forumNew,
    ForumFeed.subscribed => getString.forumSubscribed,
    ForumFeed.search => getString.forumSearchFeed,
  };

  Widget _feed(BuildContext context) {
    return Watch(() {
      if (state.feed.value == ForumFeed.overview) return _overview(context);
      if (state.signedOutSubscribed) {
        return EmptyState(
          icon: Icons.lock_outline_rounded,
          title: getString.forumSignIn,
          actionLabel: getString.logIn,
          onAction: state.signIn,
        );
      }
      if (state.feed.value == ForumFeed.search &&
          state.controller.text.trim().isEmpty) {
        return EmptyState(
          icon: Icons.search_rounded,
          title: getString.forumSearch,
        );
      }
      return _threads(context);
    });
  }

  Widget _threads(BuildContext context) {
    final scheme = context.colorScheme;
    final skeleton = state.first.value && state.loading.value;
    final items = state.items.toList();
    if (state.failed.value && items.isEmpty) {
      return EmptyState(
        icon: Icons.cloud_off_rounded,
        failed: true,
        title: getString.forumCouldntLoad,
        actionLabel: getString.retry,
        onAction: () => state.load(reset: true),
      );
    }
    if (!skeleton && items.isEmpty && !state.loading.value) {
      return EmptyState(
        icon: Icons.article_outlined,
        title: getString.forumEmpty,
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
                final card = _card(items[i]);
                return i < 10 ? card.animateStagger(i) : card;
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _overview(BuildContext context) {
    final loading = state.overviewLoading.value && state.overview.value == null;
    if (state.overviewFailed.value && state.overview.value == null) {
      return EmptyState(
        icon: Icons.cloud_off_rounded,
        failed: true,
        title: getString.forumCouldntLoad,
        actionLabel: getString.retry,
        onAction: state.loadOverview,
      );
    }
    final data = state.overview.value;
    if (!loading && (data == null || data.isEmpty)) {
      return EmptyState(
        icon: Icons.article_outlined,
        title: getString.forumEmpty,
      );
    }
    final overview = data ?? const ForumOverview();
    return RefreshIndicator(
      onRefresh: state.loadOverview,
      child: ScrollConfig(
        context,
        child: Skeletonizer(
          enabled: loading,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsetsDirectional.fromSTEB(
              Dimens.pagePad,
              Dimens.gapSm,
              Dimens.pagePad,
              120,
            ),
            children: [
              if (loading)
                for (var i = 0; i < 4; i++)
                  ForumCard(thread: ForumState.placeholder)
              else ...[
                if (overview.pinned.isNotEmpty)
                  SectionCard(
                    margin: EdgeInsets.only(bottom: Dimens.gap),
                    child: Column(
                      children: [
                        for (final t in overview.pinned)
                          ForumPinRow(thread: t, onTap: () => state.open(t)),
                      ],
                    ),
                  ),
                _section(
                  getString.forumRecentSection,
                  overview.recent,
                  onViewAll: () => state.setFeed(ForumFeed.recent),
                ),
                _section(
                  getString.forumReleaseSection,
                  overview.release,
                  onViewAll: state.viewRelease,
                ),
                _section(
                  getString.forumNewSection,
                  overview.created,
                  onViewAll: () => state.setFeed(ForumFeed.newest),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _section(
    String title,
    List<ForumThread> threads, {
    VoidCallback? onViewAll,
  }) {
    if (threads.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(bottom: Dimens.gap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: title,
            trailing: onViewAll == null
                ? null
                : TextButton(
                    onPressed: onViewAll,
                    child: Text(getString.forumViewAll),
                  ),
          ),
          SizedBox(height: Dimens.gapSm),
          for (final t in threads) _card(t),
        ],
      ),
    );
  }

  Widget _card(ForumThread thread) {
    final user = thread.replyUser ?? thread.user;
    return ForumCard(
      key: ValueKey(thread.id),
      thread: thread,
      onTap: () => state.open(thread),
      onUser: user == null ? null : () => state.openUser(user),
      onCategory: (c) => state.setCategory(c.id),
      onMedia: state.openMedia,
    );
  }
}
