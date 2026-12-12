import 'package:flutter/material.dart';

import '../../../Core/Services/Model/Forum.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../../Utils/Extensions/ContextExtensions.dart';
import '../../../Utils/Extensions/Responsive.dart';
import '../../../Utils/Nav/DpadLayers.dart';
import '../../../Utils/Nav/DpadNav.dart';
import '../../../Widgets/Components/ScrollConfig.dart';

class ForumRail extends StatelessWidget {
  final ForumFeed feed;
  final int? categoryId;
  final List<ForumCategory> categories;
  final TextEditingController search;
  final ValueChanged<String> onSearch;
  final ValueChanged<ForumFeed> onFeed;
  final ValueChanged<int?> onCategory;
  final VoidCallback onCreate;
  final bool searching;

  const ForumRail({
    super.key,
    required this.feed,
    required this.categoryId,
    required this.categories,
    required this.search,
    required this.onSearch,
    required this.onFeed,
    required this.onCategory,
    required this.onCreate,
    this.searching = false,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        Dimens.pagePad,
        Dimens.gapSm,
        Dimens.gapSm,
        Dimens.gap,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FilledButton(onPressed: onCreate, child: Text(getString.forumCreate)),
          SizedBox(height: Dimens.gapSm),
          TextField(
            controller: search,
            onChanged: onSearch,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: getString.forumSearch,
              prefixIcon: const Icon(Icons.search_rounded),
              isDense: true,
            ),
          ),
          SizedBox(height: Dimens.gapSm),
          Expanded(
            child: DpadColumn(
              memoryKey: 'forum-rail',
              child: ScrollConfig(
                context,
                child: ListView(
                  padding: EdgeInsets.only(bottom: Dimens.gapLg),
                  children: [
                    _label(context, getString.forumFeed),
                    _item(
                      context,
                      getString.forumOverview,
                      feed == ForumFeed.overview && !searching,
                      () => onFeed(ForumFeed.overview),
                    ),
                    _item(
                      context,
                      getString.forumRecent,
                      feed == ForumFeed.recent && !searching,
                      () => onFeed(ForumFeed.recent),
                    ),
                    _item(
                      context,
                      getString.forumNew,
                      feed == ForumFeed.newest && !searching,
                      () => onFeed(ForumFeed.newest),
                    ),
                    _item(
                      context,
                      getString.forumSubscribed,
                      feed == ForumFeed.subscribed && !searching,
                      () => onFeed(ForumFeed.subscribed),
                    ),
                    _item(
                      context,
                      getString.forumSearchFeed,
                      feed == ForumFeed.search || searching,
                      () => onFeed(ForumFeed.search),
                    ),
                    _label(context, getString.forumCategories),
                    _item(
                      context,
                      getString.all,
                      categoryId == null,
                      () => onCategory(null),
                    ),
                    for (final c in categories)
                      _item(
                        context,
                        c.name,
                        categoryId == c.id,
                        () => onCategory(c.id),
                        color: scheme.onSurface,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(BuildContext context, String text) => Padding(
    padding: EdgeInsetsDirectional.fromSTEB(
      Dimens.gapSm,
      Dimens.gap,
      Dimens.gapSm,
      Dimens.gapXs,
    ),
    child: Text(
      text,
      style: context.textTheme.labelMedium?.copyWith(
        color: context.colorScheme.onSurfaceVariant,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  Widget _item(
    BuildContext context,
    String label,
    bool selected,
    VoidCallback onTap, {
    Color? color,
  }) {
    final scheme = context.colorScheme;
    return DpadTap(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: Dimens.gapXs / 2),
        padding: EdgeInsets.symmetric(
          horizontal: Dimens.gapSm,
          vertical: Dimens.gapSm,
        ),
        decoration: BoxDecoration(
          color: selected ? scheme.secondaryContainer : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.bodyMedium?.copyWith(
            color: selected ? scheme.onSecondaryContainer : color,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
