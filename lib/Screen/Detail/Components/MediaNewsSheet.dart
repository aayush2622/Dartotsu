import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../Api/Services/Anilist/Data/Media.dart';
import '../../../Core/NetworkManager/NetworkManager.dart';
import '../../../Core/Services/Model/Media.dart';
import '../../../Core/State/State.dart';
import '../../../Logger.dart';
import '../../../Utils/Extensions/ContextExtensions.dart';
import '../../../Utils/Extensions/Responsive.dart';
import '../../../Utils/Function.dart';
import '../../../Widgets/Components/AppSheet.dart';
import '../../../Widgets/Components/AppSpinner.dart';
import '../../../Widgets/Components/CustomBottomDialog.dart';
import '../../../Widgets/Components/EmptyState.dart';
import '../../../Widgets/Components/SheetTile.dart';

class MediaNewsItem {
  final String title;
  final String url;
  final DateTime? date;
  final String? source;

  const MediaNewsItem({
    required this.title,
    required this.url,
    this.date,
    this.source,
  });
}

void showMediaNewsSheet(BuildContext context, Media media) {
  showCustomBottomDialog(
    context,
    AppSheet(
      title: 'News · ${media.mainName}',
      child: _MediaNewsBody(media: media),
    ),
  );
}

class _MediaNewsBody extends StatefulWidget {
  final Media media;

  const _MediaNewsBody({required this.media});

  @override
  State<_MediaNewsBody> createState() => _MediaNewsBodyState();
}

class _MediaNewsBodyState extends State<_MediaNewsBody> {
  final _loading = true.live;
  final _items = <MediaNewsItem>[].liveList;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    try {
      final list = widget.media.isAnime
          ? await _fetchAnimeNews(widget.media)
          : await _fetchMangaNews(widget.media);
      if (!mounted) return;
      _items.value = list;
    } catch (e, st) {
      logError('MediaNews', e, st);
    } finally {
      if (mounted) _loading.value = false;
    }
  }

  @override
  Widget build(BuildContext context) => Watch(() {
    if (_loading.value) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 48),
        child: Center(child: AppSpinner(size: 28)),
      );
    }
    if (_items.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 32),
        child: EmptyState(
          icon: Icons.newspaper_rounded,
          title: 'No news found for this title',
        ),
      );
    }
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.65,
      ),
      child: ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.fromLTRB(
          Dimens.gap,
          Dimens.gapXs,
          Dimens.gap,
          Dimens.gapLg,
        ),
        itemCount: _items.length,
        itemBuilder: (context, i) {
          final item = _items[i];
          final subtitle = [
            if (item.source?.isNotEmpty ?? false) item.source!,
            if (item.date != null) DateFormat.yMMMd().format(item.date!),
          ].join(' · ');
          return SheetTile(
            tinted: true,
            radius: groupedRadius(i, _items.length),
            onTap: () => openLinkInBrowser(item.url),
            leading: Icon(
              Icons.article_outlined,
              color: context.colorScheme.primary,
            ),
            title: Text(
              item.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: subtitle.isEmpty ? null : Text(subtitle),
            trailing: const Icon(Icons.open_in_new_rounded, size: 18),
          );
        },
      ),
    );
  });
}

int? _malIdOf(Media m) => m is AnilistMedia ? m.idMal : m.malId;

Future<List<MediaNewsItem>> _fetchAnimeNews(Media media) async {
  final candidates = <int>[
    ?_malIdOf(media),
    if (media.prequel != null) ?_malIdOf(media.prequel!),
    for (final r in media.relations ?? const <Media>[]) ?_malIdOf(r),
  ];
  final tried = <int>{};
  for (final id in candidates) {
    if (id <= 0 || !tried.add(id)) continue;
    final items = await _fetchKuroiruNews(id);
    if (items.isNotEmpty) return items;
  }
  return const [];
}

Future<List<MediaNewsItem>> _fetchKuroiruNews(int malId) async {
  final res = await find<NetworkManager>().get(
    'https://kuroiru.co/api/anime/$malId',
    decodeJson: false,
  );
  if (!res.isOk) return const [];
  final decoded = jsonDecode(res.data.toString());
  if (decoded is! Map<String, dynamic>) return const [];
  final arr = decoded['news'];
  if (arr is! List) return const [];
  final out = <MediaNewsItem>[];
  for (final raw in arr) {
    if (raw is! Map<String, dynamic>) continue;
    final title = (raw['title'] as String?)?.trim() ?? '';
    final link = _normalizeKuroiruLink((raw['link'] as String?) ?? '');
    if (title.isEmpty || link.isEmpty) continue;
    final time = (raw['time'] as num?)?.toInt() ?? 0;
    out.add(
      MediaNewsItem(
        title: title,
        url: link,
        date: time > 0 ? DateTime.fromMillisecondsSinceEpoch(time * 1000) : null,
        source: 'Anime News Network',
      ),
    );
  }
  out.sort((a, b) => (b.date ?? DateTime(0)).compareTo(a.date ?? DateTime(0)));
  return out;
}

String _normalizeKuroiruLink(String raw) {
  final link = raw.trim();
  if (link.isEmpty) return '';
  if (link.startsWith('http://') || link.startsWith('https://')) return link;
  final digits = link.startsWith('.') ? link.substring(1) : link;
  if (digits.isNotEmpty && RegExp(r'^\d+$').hasMatch(digits)) {
    return 'https://www.animenewsnetwork.com/news/.$digits';
  }
  return link;
}

Future<List<MediaNewsItem>> _fetchMangaNews(Media media) async {
  const base = 'https://api.mangabaka.org/v1';
  final bakaId = await _resolveBakaId(media, base);
  if (bakaId == null || bakaId <= 0) return const [];
  final res = await find<NetworkManager>().get(
    '$base/series/$bakaId/news',
    decodeJson: false,
  );
  if (!res.isOk) return const [];
  final decoded = jsonDecode(res.data.toString());
  if (decoded is! Map<String, dynamic>) return const [];
  final arr = decoded['data'];
  if (arr is! List) return const [];
  final out = <MediaNewsItem>[];
  for (final raw in arr) {
    if (raw is! Map<String, dynamic>) continue;
    final title = (raw['title'] as String?)?.trim() ?? '';
    final url = (raw['url'] as String? ?? raw['link'] as String? ?? '').trim();
    if (title.isEmpty || url.isEmpty) continue;
    final dateRaw = raw['published_at'] as String? ?? raw['date'] as String?;
    out.add(
      MediaNewsItem(
        title: title,
        url: url,
        date: dateRaw == null ? null : DateTime.tryParse(dateRaw)?.toLocal(),
        source: raw['source'] as String?,
      ),
    );
  }
  out.sort((a, b) => (b.date ?? DateTime(0)).compareTo(a.date ?? DateTime(0)));
  return out;
}

Future<int?> _resolveBakaId(Media media, String base) async {
  Future<int?> lookupSource(String url) async {
    try {
      final res = await find<NetworkManager>().get(url, decodeJson: false);
      if (!res.isOk) return null;
      final root = jsonDecode(res.data.toString());
      final series = (root as Map?)?['data']?['series'];
      if (series is List && series.isNotEmpty) {
        final id = (series.first as Map?)?['id'];
        if (id is num && id > 0) return id.toInt();
      }
    } catch (_) {}
    return null;
  }

  final alId = media is AnilistMedia ? int.tryParse(media.id) : null;
  if (alId != null && alId > 0) {
    final id = await lookupSource('$base/source/anilist/$alId');
    if (id != null) return id;
  }
  final malId = _malIdOf(media);
  if (malId != null && malId > 0) {
    final id = await lookupSource('$base/source/my-anime-list/$malId');
    if (id != null) return id;
  }
  final title = media.mainName.trim();
  if (title.isNotEmpty) {
    try {
      final encoded = Uri.encodeQueryComponent(title);
      final res = await find<NetworkManager>().get(
        '$base/series/search?q=$encoded',
        decodeJson: false,
      );
      if (res.isOk) {
        final root = jsonDecode(res.data.toString());
        final list = (root as Map?)?['data'];
        if (list is List && list.isNotEmpty) {
          final id = (list.first as Map?)?['id'];
          if (id is num && id > 0) return id.toInt();
        }
      }
    } catch (_) {}
  }
  return null;
}
