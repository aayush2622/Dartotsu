import 'package:dartotsu_extension_bridge/dartotsu_extension_bridge.dart';

import '../../../../Core/Services/Api/IdMapper.dart';
import '../../../../Core/Services/MediaService.dart';
import '../../../../Core/Services/Model/Media.dart';

class SourceTrackerLookup {
  SourceTrackerLookup._();

  static final _supportedBySource = <String, List<String>>{};

  static Future<List<String>> _supported(Source source) async {
    final key = '${source.itemType?.name}/${source.id}';
    final known = _supportedBySource[key];
    if (known != null) return known;
    try {
      return _supportedBySource[key] = await source.methods
          .getSupportedTrackers();
    } catch (_) {
      return const [];
    }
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

  static Future<DMedia?> find(
    Source source,
    Media media, {
    MediaService? service,
    required List<String> targets,
    required int Function(DMedia found, List<String> names) rank,
    void Function(String status)? onStatus,
  }) async {
    final supported = await _supported(source);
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
              (a, b) => rank(b, targets).compareTo(rank(a, targets)),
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

  static final _blocked = RegExp(
    r'\b(429|403|503)\b|cloudflare',
    caseSensitive: false,
  );

  static bool _isRateLimitOrCloudflare(Object error) =>
      _blocked.hasMatch(error.toString());
}
