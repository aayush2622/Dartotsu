import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../Core/Services/MediaService.dart';
import '../../../Core/State/State.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../../Utils/Extensions/ContextExtensions.dart';
import '../../../Utils/Extensions/Responsive.dart';
import '../../../Utils/Functions/SnackBar.dart';
import '../../../Utils/Functions/TimeAgo.dart';
import '../../../Utils/Nav/DpadNav.dart';
import '../../../Widgets/Components/AlertDialogBuilder.dart';
import '../../../Widgets/Components/AniHtml.dart';
import '../../../Widgets/Components/UserAvatar.dart';
import 'AniMediaCard.dart';
import '../SocialNavigation.dart';

const _maxIndent = 3;

class ForumCommentTile extends StatefulWidget {
  final MediaService service;
  final ForumComment comment;
  final bool threadLocked;
  final int depth;
  final ValueChanged<String>? onLink;
  final VoidCallback? onChanged;
  final ValueChanged<ForumComment>? onReply;

  const ForumCommentTile({
    super.key,
    required this.service,
    required this.comment,
    this.threadLocked = false,
    this.depth = 0,
    this.onLink,
    this.onChanged,
    this.onReply,
  });

  @override
  State<ForumCommentTile> createState() => _ForumCommentTileState();
}

class _ForumCommentTileState extends State<ForumCommentTile> {
  final _version = Trigger();

  SocialScreenView get _view => widget.service.socialView!;
  ForumComment get _c => widget.comment;
  bool get _mine => _c.user?.id == _view.currentUserId;

  Widget _body(BuildContext context) {
    final html = _c.html;
    if (html != null && html.trim().isNotEmpty) {
      return AniHtml(
        html: html,
        onLink: widget.onLink,
        linkCard: aniLinkCards(widget.service),
      );
    }
    final text = _c.text.trim();
    if (text.isEmpty) return const SizedBox.shrink();
    return AniHtml(
      html:
          '<p>${const HtmlEscape().convert(text).replaceAll('\n', '<br>')}</p>',
      onLink: widget.onLink,
      linkCard: aniLinkCards(widget.service),
    );
  }

  Future<void> _like() async {
    if (!_view.canInteract) return snackString(getString.logInToLike);
    final was = _c.isLiked;
    _c.isLiked = !was;
    _c.likeCount += was ? -1 : 1;
    _version.fire();
    unawaited(HapticFeedback.selectionClick());
    final ok = await _view.toggleForumLike(_c.id, comment: true);
    if (!ok && mounted) {
      _c.isLiked = was;
      _c.likeCount += was ? 1 : -1;
      _version.fire();
      snackString(getString.failedToLike);
    }
  }

  Future<void> _delete() async {
    final confirmed = await AlertDialogBuilder(context)
        .setTitle(getString.forumDeleteComment)
        .setMessage(getString.cantBeUndone)
        .confirm(getString.delete, getString.cancel);
    if (!confirmed) return;
    final ok = await _view.deleteForumComment(_c.id);
    if (!mounted) return;
    if (ok) {
      snackString(getString.forumDeleted);
      widget.onChanged?.call();
    } else {
      snackString(getString.failedToDelete);
    }
  }

  @override
  Widget build(BuildContext context) => Watch(() {
    _version.track();
    final scheme = context.colorScheme;
    final user = _c.user;
    final name = user?.name ?? getString.notificationSomeone;
    final step = widget.depth > 0 && widget.depth <= _maxIndent;
    final rail = widget.depth == _maxIndent;
    final column = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            DpadTap(
              onTap: user == null
                  ? null
                  : () => openProfile(
                      context,
                      widget.service,
                      id: user.id,
                      user: user,
                    ),
              child: UserAvatar(url: user?.avatar, name: name, size: 32),
            ),
            SizedBox(width: Dimens.gapSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    timeAgo(_c.createdAt),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (_mine)
              IconButton(
                tooltip: getString.delete,
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                onPressed: _delete,
              ),
          ],
        ),
        SizedBox(height: Dimens.gapXs),
        _body(context),
        Row(
          children: [
            IconButton(
              visualDensity: VisualDensity.compact,
              style: IconButton.styleFrom(
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                minimumSize: Size.zero,
              ),
              tooltip: getString.forumLike,
              onPressed: _like,
              icon: Icon(
                _c.isLiked
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                size: 18,
                color: _c.isLiked ? scheme.primary : scheme.onSurfaceVariant,
              ),
            ),
            if (!widget.threadLocked && !_c.isLocked && widget.onReply != null)
              IconButton(
                visualDensity: VisualDensity.compact,
                style: IconButton.styleFrom(
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  minimumSize: Size.zero,
                ),
                tooltip: getString.reply,
                onPressed: () => widget.onReply!(_c),
                icon: Icon(
                  Icons.reply_rounded,
                  size: 18,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            Text(
              '${_c.likeCount}',
              style: context.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        for (final child in _c.children)
          ForumCommentTile(
            service: widget.service,
            comment: child,
            threadLocked: widget.threadLocked,
            depth: widget.depth + 1,
            onLink: widget.onLink,
            onChanged: widget.onChanged,
            onReply: widget.onReply,
          ),
      ],
    );
    final threaded = rail
        ? DecoratedBox(
            decoration: BoxDecoration(
              border: BorderDirectional(
                start: BorderSide(color: scheme.outlineVariant, width: 2),
              ),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.only(start: Dimens.gapSm),
              child: column,
            ),
          )
        : column;
    if (!step) return threaded;
    return Padding(
      padding: EdgeInsetsDirectional.only(start: Dimens.gapLg),
      child: threaded,
    );
  });
}
