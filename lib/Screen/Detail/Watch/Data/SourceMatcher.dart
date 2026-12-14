import '../../../Extension/Data/SourceSearchFilters.dart';

import 'package:dartotsu_extension_bridge/dartotsu_extension_bridge.dart';

import 'Media/MediaRecord.dart';
import '../../../../Core/Services/Api/IdMapper.dart';
import '../../../../Core/Services/MediaService.dart';
import '../../../../Core/Services/Model/Media.dart';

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
    final trackerMatch = await _findByTracker(
      source,
      media,
      service: service,
      targets: targets,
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
    if (best == null) {
      if (failure != null && failures == tried.length) {
        Error.throwWithStackTrace(failure.$1, failure.$2);
      }
      return null;
    }
    final needed = mode == 'exact' ? 90 : 0;
    return best.score >= needed ? best.media : null;
  }

  static const _maxTrackerLookups = 2;
  static const _numericTrackers = {
    'anilist',
    'mal',
    'kitsu',
    'simkl',
    'mangabaka',
    'mangaupdates',
  };
  static const _showLevelTrackers = {'tmdb', 'imdb', 'simkl'};

  static Future<DMedia?> _findByTracker(
    Source source,
    Media media, {
    MediaService? service,
    required List<String> targets,
    void Function(String status)? onStatus,
  }) async {
    final List<String> supported;
    try {
      supported = await source.methods.getSupportedTrackers();
    } catch (_) {
      return null;
    }
    if (supported.isEmpty) return null;

    final trackerIds = await _collectTrackerIds(
      media,
      service: service,
      supported: supported,
    );
    if (trackerIds.isEmpty) return null;

    var attempts = 0;
    for (final tracker in supported) {
      final externalId = trackerIds[tracker]?.trim();
      if (externalId == null || externalId.isEmpty) continue;
      if (attempts >= _maxTrackerLookups) break;
      attempts++;
      onStatus?.call('$tracker:$externalId');
      try {
        final pages = await source.methods.searchByTracker(
          tracker,
          externalId,
          page: 1,
        );
        final matches = [
          for (final m in pages.list)
            if (m.url != null && (m.title?.isNotEmpty ?? false)) m,
        ];
        if (matches.isNotEmpty) {
          // Show-level trackers can return multiple seasons; rank by title.
          if (matches.length > 1 &&
              _showLevelTrackers.contains(tracker) &&
              targets.isNotEmpty) {
            matches.sort(
              (a, b) => _score(b, targets).compareTo(_score(a, targets)),
            );
          }
          return matches.first;
        }
      } catch (e) {
        if (_isRateLimitOrCloudflare(e)) break;
      }
    }
    return null;
  }

  static Future<Map<String, String>> _collectTrackerIds(
    Media media, {
    MediaService? service,
    required List<String> supported,
  }) async {
    final out = <String, String>{};

    void addNumeric(String key, int? value) {
      if (value != null && value > 0) {
        out.putIfAbsent(key, () => '$value');
      }
    }

    if (service != null) {
      final rawId = media.id.trim();
      if (_numericTrackers.contains(service.id)) {
        addNumeric(service.id, int.tryParse(rawId));
      } else if (service.id == 'animeplanet') {
        final slug = rawId.toLowerCase();
        if (slug.isNotEmpty && !slug.contains('/')) {
          out.putIfAbsent('animeplanet', () => slug);
        }
      }
      final adapterIds = service.syncAdapter?.idsOf(media);
      if (adapterIds != null) {
        for (final entry in adapterIds.entries) {
          addNumeric(entry.key, entry.value);
        }
      }
    }
    addNumeric('mal', media.malId);

    if (!supported.any(out.containsKey) && service != null) {
      try {
        final resolved = await IdMapper.resolve(
          service,
          media,
          need: supported.toSet(),
        ).timeout(const Duration(seconds: 4));
        for (final key in _numericTrackers) {
          addNumeric(key, resolved[key]);
        }
        if (resolved.tmdb != null && resolved.tmdb! > 0) {
          final prefix = media.format == 'MOVIE' ? 'movie:' : 'tv:';
          out.putIfAbsent('tmdb', () => '$prefix${resolved.tmdb}');
        }
        final imdb = resolved.imdb?.trim().toLowerCase();
        if (imdb != null && RegExp(r'^tt\d+$').hasMatch(imdb)) {
          out.putIfAbsent('imdb', () => imdb);
        }
      } catch (_) {}
    }

    return out;
  }

  static bool _isRateLimitOrCloudflare(Object error) {
    final msg = error.toString().toLowerCase();
    return msg.contains('429') ||
        msg.contains('cloudflare') ||
        msg.contains('403') ||
        msg.contains('503');
  }
}
