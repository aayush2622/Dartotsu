import 'dart:convert';
import 'dart:io';

import '../../Api/Services/Anilist/Data/Media.dart';
import '../../Core/Services/Model/Media.dart';
import '../../Logger.dart';

/// Cached lookup for upcoming/recent English dub releases from the same
/// AniSchedule feed Dantotsu uses.
class DubFeed {
  static const _feedUrl =
      'https://raw.githubusercontent.com/RockinChaos/AniSchedule/master/readable/dub-episode-feed-readable.json';

  final Set<int> anilistIds;
  final Set<int> malIds;
  final Map<int, DubEpisodeInfo> byAnilistId;
  final Map<int, DubEpisodeInfo> byMalId;

  const DubFeed({
    required this.anilistIds,
    required this.malIds,
    required this.byAnilistId,
    required this.byMalId,
  });

  static DubFeed? _cached;
  static Future<DubFeed?>? _inFlight;

  bool matches(Media media) {
    final mal = media is AnilistMedia ? media.idMal : media.malId;
    if (mal != null && malIds.contains(mal)) return true;
    final id = int.tryParse(media.id);
    if (id != null && anilistIds.contains(id)) return true;
    return false;
  }

  DubEpisodeInfo? infoFor(Media media) {
    final mal = media is AnilistMedia ? media.idMal : media.malId;
    if (mal != null && byMalId.containsKey(mal)) return byMalId[mal];
    final id = int.tryParse(media.id);
    if (id != null && byAnilistId.containsKey(id)) return byAnilistId[id];
    return null;
  }

  static Future<DubFeed?> load() {
    if (_cached != null) return Future.value(_cached);
    return _inFlight ??= _fetch().whenComplete(() => _inFlight = null);
  }

  static Future<DubFeed?> _fetch() async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 12);
    try {
      final req = await client.getUrl(Uri.parse(_feedUrl));
      final res = await req.close();
      if (res.statusCode < 200 || res.statusCode >= 300) return null;
      final body = await utf8.decoder.bind(res).join();
      final decoded = jsonDecode(body);
      if (decoded is! List) return null;

      final anilistIds = <int>{};
      final malIds = <int>{};
      final byAnilistId = <int, DubEpisodeInfo>{};
      final byMalId = <int, DubEpisodeInfo>{};

      for (final raw in decoded) {
        if (raw is! Map<String, dynamic>) continue;
        final id = (raw['id'] as num?)?.toInt();
        final idMal = (raw['idMal'] as num?)?.toInt();
        final ep = raw['episode'] as Map<String, dynamic>?;
        final info = ep == null
            ? null
            : DubEpisodeInfo(
                aired: (ep['aired'] as num?)?.toInt(),
                airedAt: _parseTime(ep['airedAt'] as String?),
                addedAt: _parseTime(ep['addedAt'] as String?),
              );
        if (id != null) {
          anilistIds.add(id);
          if (info != null) byAnilistId[id] = info;
        }
        if (idMal != null) {
          malIds.add(idMal);
          if (info != null) byMalId[idMal] = info;
        }
      }

      if (anilistIds.isEmpty && malIds.isEmpty) return null;
      return _cached = DubFeed(
        anilistIds: anilistIds,
        malIds: malIds,
        byAnilistId: byAnilistId,
        byMalId: byMalId,
      );
    } catch (e, st) {
      logError('DubFeed', e, st);
      return null;
    } finally {
      client.close(force: true);
    }
  }

  static DateTime? _parseTime(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    return DateTime.tryParse(raw)?.toLocal();
  }
}

class DubEpisodeInfo {
  final int? aired;
  final DateTime? airedAt;
  final DateTime? addedAt;

  const DubEpisodeInfo({this.aired, this.airedAt, this.addedAt});
}
