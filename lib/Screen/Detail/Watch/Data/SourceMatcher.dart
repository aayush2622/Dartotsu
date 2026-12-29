import '../../../Extension/Data/SourceSearchFilters.dart';

import 'package:dartotsu_extension_bridge/dartotsu_extension_bridge.dart';

import 'Media/MediaRecord.dart';
import 'SourceTrackerLookup.dart';
import '../../../../Core/Services/MediaService.dart';
import '../../../../Core/Services/Model/Media.dart';
import '../../../../Logger.dart';

import 'package:dartotsu_extension_bridge/toolkit.dart';

class SourceMatch {
  final DMedia media;
  final int score;
  const SourceMatch(this.media, this.score);
}

class SourceMatcher {
  SourceMatcher._();

  static DMedia? saved(MediaService service, Source source, Media media) {
    final match = MediaRecords.of(service, media).matches[source.id];
    if (match == null) return null;
    return DMedia(title: match.title, url: match.url, cover: match.cover);
  }

  static void save(
    MediaService service,
    Source source,
    Media media,
    DMedia match,
  ) {
    final url = match.url;
    final id = source.id;
    if (url == null || id == null) return;
    MediaRecords.of(service, media).matches[id] = SourceMatchRecord(
      title: match.title,
      url: url,
      cover: match.cover,
    );
    MediaRecords.save(service, media);
  }

  static void forget(MediaService service, Source source, Media media) {
    MediaRecords.of(service, media).matches.remove(source.id);
    MediaRecords.save(service, media);
  }

  static List<String> names(Media media) {
    final seen = <String>{};
    return [
          media.name,
          media.nameRomaji,
          media.userPreferredName,
          ...media.synonyms.where(_latin),
        ]
        .whereType<String>()
        .where((n) => n.trim().isNotEmpty && seen.add(n))
        .toList();
  }

  static final _seasonWords = RegExp(
    r'[\s:\-–]*\b(?:(?:\d+(?:st|nd|rd|th)|first|second|third|fourth|fifth|final)\s+season|season\s*\d+|part\s*\d+|cour\s*\d+)\b',
    caseSensitive: false,
  );

  static String withoutSeason(String title) => title
      .replaceAll(_seasonWords, '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  static bool _latin(String value) =>
      RegExp(r'^[a-zA-Z0-9\s]+$').hasMatch(value);

  static int _score(DMedia found, List<String> names) =>
      bestTitleRatio([found.title], names);

  static Future<List<SourceMatch>> search(
    Source source,
    String term,
    List<String> names,
  ) async {
    final pages = await source.methods.search(
      term,
      1,
      SourceSearchFilters.json(source),
    );
    final list = [
      for (final m in pages.list)
        if (m.url != null && (m.title?.isNotEmpty ?? false))
          SourceMatch(m, _score(m, names)),
    ]..sort((a, b) => b.score.compareTo(a.score));
    return list;
  }

  static Future<DMedia?> find(
    Source source,
    Media media, {
    MediaService? service,
    required String mode,
    void Function(String status)? onStatus,
  }) async {
    final targets = names(media);
    final trackerMatch = await SourceTrackerLookup.find(
      source,
      media,
      service: service,
      targets: targets,
      rank: _score,
      onStatus: onStatus,
    );
    if (trackerMatch != null) return trackerMatch;

    final terms = <String>[
      media.mainName,
      if (media.nameRomaji?.isNotEmpty ?? false) media.nameRomaji!,
      ...targets,
    ];
    final tried = <String>{};
    SourceMatch? best;
    (Object, StackTrace)? failure;
    var failures = 0;
    for (final term in terms) {
      if (term.trim().isEmpty || !tried.add(term.toLowerCase())) continue;
      onStatus?.call(term);
      final List<SourceMatch> found;
      try {
        found = await search(source, term, targets);
      } catch (e, st) {
        failure ??= (e, st);
        failures++;
        if (tried.length >= 4) break;
        continue;
      }
      if (found.isNotEmpty &&
          (best == null || found.first.score > best.score)) {
        best = found.first;
      }
      if (best != null && best.score >= 96) break;
      if (tried.length >= 4) break;
    }
    if (best == null && failures < tried.length) {
      // Some sources list a series once and leave the season out of its name.
      final shorter = [
        for (final term in terms) withoutSeason(term),
      ].where((t) => t.isNotEmpty && !tried.contains(t.toLowerCase())).toSet();
      for (final term in shorter.take(2)) {
        onStatus?.call(term);
        try {
          final found = await search(source, term, targets);
          if (found.isEmpty) continue;
          best = found.first;
          break;
        } catch (e) {
          Logger.log('Search for "$term" failed: $e');
        }
      }
    }
    if (best == null) {
      if (failure != null && failures == tried.length) {
        Error.throwWithStackTrace(failure.$1, failure.$2);
      }
      return null;
    }
    final needed = mode == 'exact' ? 90 : 0;
    return best.score >= needed ? best.media : null;
  }
}
