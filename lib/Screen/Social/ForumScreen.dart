import 'package:flutter/material.dart';

import '../../Utils/Animation/WidgetAnimations.dart';

import 'package:skeletonizer/skeletonizer.dart';

import '../../Api/Discord/DiscordPresence.dart';

import '../../Core/Services/MediaService.dart';
import '../../Core/State/State.dart';
import '../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../Utils/Extensions/ContextExtensions.dart';
import '../../Utils/Extensions/Responsive.dart';
import '../../Widgets/Components/AppBars.dart';
import '../../Widgets/Components/AppControls.dart';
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
  final int? categoryId;

  const ForumScreen({super.key, required this.service, this.categoryId});

  @override
  State<ForumScreen> createState() => _ForumScreenState();
}

class _ForumScreenState extends BaseScreen<ForumScreen>
    with ScreenStateHost<ForumScreen, ForumState> {
  @override
  ForumState buildState() =>
      ForumState(widget.service, categoryId: widget.categoryId);

  @override
  DiscordPresence? get presence => state.presence;

  @override
  Widget buildContent(BuildContext context) {
    final wide = !isMobile;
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
          Watch(
            () => AppChoiceChips<ForumFeed?>(
              scrollable: true,
              value: state.searching ? null : state.feed.value,
              onChanged: (feed) => state.setFeed(feed!),
              options: [
                for (final feed in ForumFeed.values)
                  if (feed != ForumFeed.search)
                    AppSegment(feed, label: _feedLabel(feed)),
              ],
            ),
          ),
        ),
        _chipRow(
          Watch(
            () => AppChoiceChips<int?>(
              scrollable: true,
              value: state.category.value,
              onChanged: state.setCategory,
              options: [
                AppSegment(null, label: getString.all),
                for (final c in state.view.forumCategories)
                  AppSegment(c.id, label: c.name),
              ],
            ),
          ),
        ),
        Expanded(child: _feed(context)),
      ],
    );
  }

  Widget _chipRow(Widget chips) => Padding(
    padding: EdgeInsetsDirectional.symmetric(
      horizontal: Dimens.pagePad,
      vertical: Dimens.gapXs,
    ),
    child: chips,
  );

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
              addAutomaticKeepAlives: false,
              addRepaintBoundaries: true,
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
    final rows = _overviewRows(overview);
    return RefreshIndicator(
      onRefresh: state.loadOverview,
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
              120,
            ),
            itemCount: loading ? 4 : rows.length,
            itemBuilder: (context, i) {
              if (loading) return ForumCard(thread: ForumState.placeholder);
              return _overviewRow(context, rows[i]);
            },
          ),
        ),
      ),
    );
  }

  List<_OverviewRow> _overviewRows(ForumOverview overview) {
    final rows = <_OverviewRow>[];
    if (overview.pinned.isNotEmpty) rows.add(_Pins(overview.pinned));
    void section(
      String title,
      List<ForumThread> threads,
      VoidCallback? onViewAll,
    ) {
      if (threads.isEmpty) return;
      rows.add(_Heading(title, onViewAll));
      for (final thread in threads) {
        rows.add(_ThreadRow(thread));
      }
    }

    section(
      getString.forumRecentSection,
      overview.recent,
      () => state.setFeed(ForumFeed.recent),
    );
    section(getString.forumReleaseSection, overview.release, state.viewRelease);
    section(
      getString.forumNewSection,
      overview.created,
      () => state.setFeed(ForumFeed.newest),
    );
    return rows;
  }

  Widget _overviewRow(BuildContext context, _OverviewRow row) {
    return switch (row) {
      _Pins(:final threads) => SectionCard(
        margin: EdgeInsets.only(bottom: Dimens.gap),
        child: Column(
          children: [
            for (final thread in threads)
              ForumPinRow(
                thread: thread,
                onTap: () => state.open(thread),
              ).animateDropIn(),
          ],
        ),
      ),
      _Heading(:final title, :final onViewAll) => Padding(
        padding: EdgeInsets.only(top: Dimens.gapSm, bottom: Dimens.gapSm),
        child: SectionHeader(
          title: title,
          trailing: onViewAll == null
              ? null
              : TextButton(
                  onPressed: onViewAll,
                  child: Text(getString.forumViewAll),
                ),
        ),
      ),
      _ThreadRow(:final thread) => _card(thread).animateDropIn(),
    };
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

sealed class _OverviewRow {}

class _Pins extends _OverviewRow {
  final List<ForumThread> threads;

  _Pins(this.threads);
}

class _Heading extends _OverviewRow {
  final String title;
  final VoidCallback? onViewAll;

  _Heading(this.title, this.onViewAll);
}

class _ThreadRow extends _OverviewRow {
  final ForumThread thread;

  _ThreadRow(this.thread);
}
