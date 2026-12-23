import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../Core/Services/Model/Forum.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../../Utils/Extensions/ContextExtensions.dart';
import '../../../Utils/Extensions/Responsive.dart';
import '../../../Utils/Functions/TimeAgo.dart';
import '../../../Utils/Nav/DpadNav.dart';
import '../../../Widgets/Components/SectionCard.dart';
import '../../../Widgets/Components/UserAvatar.dart';

(Color, Color) forumCategoryColors(ColorScheme scheme, int id) => switch (id) {
  1 || 18 => (scheme.primary, scheme.onPrimary),
  2 || 3 => (scheme.tertiary, scheme.onTertiary),
  4 || 5 || 10 => (scheme.secondary, scheme.onSecondary),
  8 || 15 => (scheme.primaryContainer, scheme.onPrimaryContainer),
  9 || 16 => (scheme.tertiaryContainer, scheme.onTertiaryContainer),
  12 => (scheme.error, scheme.onError),
  13 || 19 => (scheme.secondaryContainer, scheme.onSecondaryContainer),
  _ => (scheme.surfaceContainerHighest, scheme.onSurface),
};

(Color, Color) forumMediaColors(ColorScheme scheme) =>
    (scheme.primary, scheme.onPrimary);

class ForumCounts extends StatelessWidget {
  final int views;
  final int replies;

  const ForumCounts({super.key, required this.views, required this.replies});

  @override
  Widget build(BuildContext context) {
    final style = context.textTheme.labelSmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _count(Icons.visibility_outlined, views, style),
        SizedBox(width: Dimens.gapSm),
        _count(Icons.chat_bubble_outline_rounded, replies, style),
      ],
    );
  }

  Widget _count(IconData icon, int n, TextStyle? style) {
    final color = style?.color;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 3),
        Text('$n', style: style),
      ],
    );
  }
}

class ForumChip extends StatelessWidget {
  final String label;
  final Color background;
  final Color foreground;
  final VoidCallback? onTap;

  const ForumChip({
    super.key,
    required this.label,
    required this.background,
    required this.foreground,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final skeleton = Skeletonizer.maybeOf(context)?.enabled == true;
    final scheme = context.colorScheme;
    final chip = Container(
      constraints: const BoxConstraints(maxWidth: 160),
      padding: EdgeInsets.symmetric(
        horizontal: Dimens.gapSm,
        vertical: Dimens.gapXs,
      ),
      decoration: BoxDecoration(
        color: skeleton ? scheme.surfaceContainerHighest : background,
        borderRadius: Dimens.borderSm,
      ),
      child: Text(
        label.toLowerCase(),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.textTheme.labelSmall?.copyWith(
          color: skeleton ? scheme.onSurfaceVariant : foreground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
    if (onTap == null) return chip;
    return DpadTap(onTap: onTap, borderRadius: Dimens.borderSm, child: chip);
  }
}

class ForumCard extends StatelessWidget {
  final ForumThread thread;
  final VoidCallback? onTap;
  final void Function(ForumCategory category)? onCategory;
  final void Function(ForumMedia media)? onMedia;
  final void Function()? onUser;
  final bool compact;
  final String? hideMediaId;

  const ForumCard({
    super.key,
    required this.thread,
    this.onTap,
    this.onCategory,
    this.onMedia,
    this.onUser,
    this.compact = false,
    this.hideMediaId,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final preview = thread.preview;
    return DpadTap(
      onTap: onTap,
      borderRadius: Dimens.border,
      child: SectionCard(
        margin: EdgeInsets.only(bottom: Dimens.gapSm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    thread.title,
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(width: Dimens.gapSm),
                ForumCounts(
                  views: thread.viewCount,
                  replies: thread.replyCount,
                ),
              ],
            ),
            if (!compact && preview.isNotEmpty) ...[
              SizedBox(height: Dimens.gapXs),
              Text(
                preview,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
            SizedBox(height: Dimens.gapSm),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(child: _reply(context)),
                SizedBox(width: Dimens.gapSm),
                Flexible(
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: _chips(context),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _reply(BuildContext context) {
    final scheme = context.colorScheme;
    final reply = thread.replyUser;
    final author = reply ?? thread.user;
    if (author == null) return const SizedBox.shrink();
    final replied = reply != null;
    final when = timeAgo(replied ? thread.repliedAt : thread.createdAt);
    return DpadTap(
      onTap: onUser,
      ripple: false,
      child: Row(
        children: [
          UserAvatar(url: author.avatar, name: author.name, size: 28),
          SizedBox(width: Dimens.gapSm),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: context.textTheme.labelMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
                children: [
                  if (!replied) TextSpan(text: '${getString.forumByPrefix} '),
                  TextSpan(
                    text: author.name,
                    style: context.textTheme.labelMedium?.copyWith(
                      color: Skeletonizer.maybeOf(context)?.enabled == true
                          ? scheme.onSurfaceVariant
                          : scheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (replied)
                    TextSpan(text: ' ${getString.forumReplied(when)}')
                  else if (when.isNotEmpty)
                    TextSpan(text: ' · $when'),
                ],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _chips(BuildContext context) {
    final scheme = context.colorScheme;
    return Wrap(
      spacing: Dimens.gapXs,
      runSpacing: Dimens.gapXs,
      alignment: WrapAlignment.end,
      children: [
        for (final c in thread.categories)
          if (c.name.isNotEmpty)
            ForumChip(
              label: c.name,
              background: forumCategoryColors(scheme, c.id).$1,
              foreground: forumCategoryColors(scheme, c.id).$2,
              onTap: onCategory == null ? null : () => onCategory!(c),
            ),
        for (final m in thread.media)
          if (m.title.isNotEmpty && m.id != hideMediaId)
            ForumChip(
              label: m.title,
              background: forumMediaColors(scheme).$1,
              foreground: forumMediaColors(scheme).$2,
              onTap: onMedia == null ? null : () => onMedia!(m),
            ),
      ],
    );
  }
}

class ForumPinRow extends StatelessWidget {
  final ForumThread thread;
  final VoidCallback? onTap;

  const ForumPinRow({super.key, required this.thread, this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return DpadTap(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: Dimens.gapSm),
        child: Row(
          children: [
            Icon(Icons.push_pin_rounded, size: 16, color: scheme.primary),
            SizedBox(width: Dimens.gapSm),
            Expanded(
              child: Text(
                thread.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(width: Dimens.gapSm),
            ForumCounts(views: thread.viewCount, replies: thread.replyCount),
          ],
        ),
      ),
    );
  }
}
