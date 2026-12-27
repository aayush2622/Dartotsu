import 'dart:async';

import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../Core/Offline/OfflineMode.dart';
import '../../../Core/Services/MediaService.dart';
import '../../../Core/Services/Model/Media.dart';
import '../../../Core/State/State.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../../Utils/Extensions/ContextExtensions.dart';
import '../../../Utils/Extensions/Responsive.dart';
import '../../../Widgets/Components/ScreenState.dart';
import '../../../Widgets/Components/SectionCard.dart';
import '../../Social/Components/ForumCard.dart';
import '../../Social/ForumState.dart';
import 'MediaForumState.dart';

class MediaForumSection extends StatefulWidget {
  final Media media;
  final DetailScreenView view;
  final Live<bool>? detailsLoading;

  const MediaForumSection({
    super.key,
    required this.media,
    required this.view,
    this.detailsLoading,
  });

  @override
  State<MediaForumSection> createState() => _MediaForumSectionState();
}

class _MediaForumSectionState extends State<MediaForumSection>
    with ScreenStateHost<MediaForumSection, MediaForumState> {
  Disposer? _gate;

  @override
  MediaForumState buildState() =>
      MediaForumState(widget.view.service, widget.media);

  @override
  void initState() {
    super.initState();
    final gate = widget.detailsLoading;
    if (gate != null) {
      _gate = onChange(gate, (loading) {
        if (!loading) unawaited(state.load());
      });
    }
    if (gate == null || !gate.value) unawaited(state.ensure());
  }

  @override
  void dispose() {
    _gate?.dispose();
    super.dispose();
  }

  bool get _threadsOn =>
      !find<OfflineMode>().isOffline.value &&
      widget.view.service.socialView?.hasForum == true;

  @override
  Widget build(BuildContext context) => Watch(() => _build(context));

  Widget _build(BuildContext context) {
    if (!_threadsOn) return const SizedBox.shrink();
    final loading = state.loading.value;
    final failed = state.failed.value;
    final started = state.started.value;
    final items = state.items.toList();
    final pending = items.isEmpty && !failed && (loading || !started);
    if (pending) return _skeleton(context);
    if (items.isEmpty && !failed && !widget.view.service.isLoggedIn) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Dimens.pagePad),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(context),
          if (failed && items.isEmpty)
            _note(
              context,
              getString.forumCouldntLoad,
              action: getString.retry,
              onAction: () => unawaited(state.load()),
            )
          else if (items.isEmpty)
            _note(context, getString.forumEmpty)
          else ...[
            for (final thread in items) _card(thread),
            if (state.hasNext.value)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: state.openAll,
                  child: Text(getString.forumViewAll),
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _skeleton(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: Dimens.pagePad),
    child: Skeletonizer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(context),
          for (var i = 0; i < 2; i++)
            ForumCard(thread: ForumState.placeholder, compact: true),
        ],
      ),
    ),
  );

  Widget _header(BuildContext context) => SectionHeader(
    title: getString.forumThreads,
    onTap: state.items.isEmpty ? null : state.openAll,
    trailing: TextButton(
      style: TextButton.styleFrom(
        visualDensity: VisualDensity.compact,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: EdgeInsets.symmetric(horizontal: Dimens.gapSm),
      ),
      onPressed: () => unawaited(state.create()),
      child: Text(getString.forumCreate),
    ),
  );

  Widget _note(
    BuildContext context,
    String text, {
    String? action,
    VoidCallback? onAction,
  }) => Padding(
    padding: EdgeInsets.only(top: Dimens.gapXs),
    child: Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        if (action != null)
          TextButton(onPressed: onAction, child: Text(action)),
      ],
    ),
  );

  Widget _card(ForumThread thread) {
    final user = thread.replyUser ?? thread.user;
    return ForumCard(
      key: ValueKey(thread.id),
      thread: thread,
      compact: true,
      hideMediaId: widget.media.id,
      onTap: () => state.open(thread),
      onUser: user == null ? null : () => state.openUser(user),
      onCategory: state.openCategory,
    );
  }
}
