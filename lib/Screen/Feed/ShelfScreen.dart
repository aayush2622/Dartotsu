import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../Api/Discord/DiscordPresence.dart';
import '../../Core/Services/Model/Media.dart';
import '../../Core/ThemeManager/CardStyleController.dart';
import '../../Model/CardStyle.dart';
import '../../Utils/Extensions/CardStyleMetrics.dart';
import '../../Utils/Extensions/Responsive.dart';
import '../../Widgets/Components/AppBars.dart';
import '../../Widgets/Components/BaseScreen.dart';
import '../../Widgets/Components/EmptyState.dart';
import '../../Widgets/Components/ScrollConfig.dart';
import '../../Widgets/Shelf/CardShelfState.dart';
import '../../Widgets/Shelf/PosterCard.dart';
import '../../Core/State/State.dart';
import '../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../Utils/Nav/DpadLayers.dart';
import '../../Widgets/Components/ScreenState.dart';
import 'ShelfState.dart';

class ShelfScreen extends StatefulWidget {
  final String title;
  final List<Media> media;
  final Future<List<Media>?> Function()? loadMore;
  final ShelfCardItem Function(BuildContext context, int index, Media media)
  itemFor;

  const ShelfScreen({
    super.key,
    required this.title,
    required this.media,
    required this.itemFor,
    this.loadMore,
  });

  @override
  State<ShelfScreen> createState() => _ShelfScreenState();
}

class _ShelfScreenState extends BaseScreen<ShelfScreen>
    with ScreenStateHost<ShelfScreen, ShelfState> {
  @override
  ShelfState buildState() => ShelfState(
    title: widget.title,
    media: widget.media,
    loader: widget.loadMore,
  );

  @override
  DiscordPresence? get presence => state.presence;

  @override
  Widget buildContent(BuildContext context) {
    final visible = state.filteredItems;
    final searching = state.searching.value;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppScreenBar(
        title: searching ? null : widget.title,
        titleWidget: searching
            ? TextField(
                controller: state.searchController,
                autofocus: true,
                textInputAction: TextInputAction.search,
                onChanged: (v) => state.query.value = v,
                decoration: InputDecoration(
                  hintText: widget.title,
                  border: InputBorder.none,
                  isDense: true,
                ),
              )
            : null,
        actions: [
          IconButton(
            tooltip: searching ? getString.cancel : getString.search,
            icon: Icon(searching ? Icons.close_rounded : Icons.search_rounded),
            onPressed: state.toggleSearch,
          ),
          if (visible.isNotEmpty)
            IconButton(
              tooltip: getString.shelfRandom,
              icon: const Icon(Icons.casino_rounded),
              onPressed: () {
                final i = state.randomIndex(visible.length);
                widget.itemFor(context, i, visible[i]).onTap?.call();
              },
            ),
        ],
      ),
      body: visible.isEmpty ? _empty() : _grid(context, visible),
    );
  }

  Widget _empty() =>
      EmptyState(icon: Icons.inbox_rounded, title: getString.nothingHereYet);

  Widget _grid(BuildContext context, List<Media> visible) {
    final style = tryFind<CardStyleController>()?.current ?? CardStyle.cozy;
    final tail = state.query.value.trim().isEmpty && state.more.value ? 8 : 0;
    return NotificationListener<ScrollNotification>(
      onNotification: state.onScroll,
      child: ScrollConfig(
        context,
        child: DpadColumn(
          child: GridView.builder(
            padding: EdgeInsets.fromLTRB(
              Dimens.pagePad,
              Dimens.gapSm,
              Dimens.pagePad,
              Dimens.gapXl,
            ),
            gridDelegate: style.posterGrid(context),
            itemCount: visible.length + (state.loading.value ? tail : 0),
            itemBuilder: (context, i) {
              if (i >= visible.length) {
                return Skeletonizer(
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: _card(ShelfCardItem.skeleton(), skeleton: true),
                  ),
                );
              }
              final item = widget.itemFor(context, i, visible[i]);
              return Align(
                key: ValueKey('shelf:${visible[i].id}'),
                alignment: Alignment.topCenter,
                child: _card(item),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _card(ShelfCardItem item, {bool skeleton = false}) => PosterCard.item(
    item,
    heroTag: item.heroTag == null ? null : 'shelf:${item.heroTag}',
    skeleton: skeleton,
  );
}
