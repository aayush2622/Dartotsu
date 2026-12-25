import 'package:flutter/material.dart';

import '../../../Core/Services/Model/Media.dart';
import '../../../Core/Services/Screens/DetailHost.dart';
import '../../../Core/Services/Screens/ScreenWidget.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../../Utils/Extensions/ContextExtensions.dart';
import '../../../Utils/Extensions/Responsive.dart';
import '../../../Widgets/Components/CachedNetworkImage.dart';
import '../../../Utils/Extensions/ClickCursor.dart';
import '../../../Utils/Functions/NavigateToScreen.dart';
import '../../../Widgets/Components/Clickable.dart';
import '../../WatchOrder/WatchOrderScreen.dart';
import 'MediaNewsSheet.dart';

List<ScreenWidget> prequelSequelWidgets(DetailHost host, Media m) {
  Media? find(String label) {
    for (final r in m.relations ?? const <Media>[]) {
      if (r.relation?.toLowerCase() == label) return r;
    }
    return null;
  }

  final prequel = m.prequel ?? find('prequel');
  final sequel = m.sequel ?? find('sequel');
  if (prequel == null && sequel == null && _isLiveAction(m)) return const [];
  return [
    ScreenWidget.extra(
      DetailRelated(
        host,
        key: ValueKey('related-${m.id}'),
        prequel: prequel,
        sequel: sequel,
      ),
    ),
  ];
}

bool _isLiveAction(Media m) =>
    const ['movies/', 'tv/', 'shows/'].any(m.id.startsWith);

class DetailRelated extends StatelessWidget {
  final DetailHost host;
  final Media? prequel;
  final Media? sequel;

  const DetailRelated(this.host, {this.prequel, this.sequel, super.key});

  Widget _chip(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onPressed,
  ) {
    final primary = context.colorScheme.primary;
    return ActionChip(
      mouseCursor: kClickCursor,
      avatar: Icon(icon, size: 18, color: primary),
      label: Text(label),
      labelStyle: context.textTheme.labelLarge?.copyWith(
        color: primary,
        fontWeight: FontWeight.w700,
      ),
      color: WidgetStatePropertyAll(primary.withValues(alpha: 0.18)),
      side: BorderSide(color: primary.withValues(alpha: 0.6)),
      onPressed: onPressed,
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasCards = prequel != null || sequel != null;
    final media = host.media.value;
    final liveAction = _isLiveAction(media);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Dimens.pagePad),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hasCards)
            Row(
              children: [
                if (prequel != null)
                  Expanded(child: _card(context, getString.prequel, prequel!)),
                if (prequel != null && sequel != null)
                  SizedBox(width: Dimens.gap),
                if (sequel != null)
                  Expanded(child: _card(context, getString.sequel, sequel!)),
              ],
            ),
          if (hasCards && !liveAction) SizedBox(height: Dimens.gapSm),
          if (!liveAction)
            Wrap(
              spacing: Dimens.gapSm,
              runSpacing: Dimens.gapXs,
              children: [
                if (media.isAnime)
                  _chip(
                    context,
                    Icons.account_tree_rounded,
                    getString.watchOrder,
                    () => navigateToPage(
                      context,
                      WatchOrderScreen(service: host.service, media: media),
                    ),
                  ),
                _chip(
                  context,
                  Icons.newspaper_rounded,
                  getString.mediaNews,
                  () => showMediaNewsSheet(context, host.service, media),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, String label, Media media) {
    final scheme = context.colorScheme;
    final image = media.banner ?? media.cover;
    return Clickable(
      onTap: () => host.open(media, null),
      child: ClipRRect(
        borderRadius: Dimens.borderSm,
        child: SizedBox(
          height: 104,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (image == null)
                ColoredBox(color: scheme.surfaceContainerHigh)
              else
                cachedNetworkImage(
                  imageUrl: image,
                  fit: BoxFit.cover,
                  placeholder: (_, _) =>
                      ColoredBox(color: scheme.surfaceContainerHigh),
                  errorWidget: (_, _, _) =>
                      ColoredBox(color: scheme.surfaceContainerHigh),
                ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.15),
                      Colors.black.withValues(alpha: 0.78),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(Dimens.gap),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: Colors.white70,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      media.mainName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
