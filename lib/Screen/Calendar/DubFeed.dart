import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../Api/Services/Anilist/Data/Media.dart';
import '../../Core/NetworkManager/NetworkManager.dart';
import '../../Core/Services/Model/Media.dart';
import '../../Core/State/State.dart';
import '../../Logger.dart';

/// Latest dubbed episode per title, from the AniSchedule feed Dantotsu uses.
class DubFeed {
  static const _feedUrl =
      'https://raw.githubusercontent.com/RockinChaos/AniSchedule/master/readable/dub-episode-feed-readable.json';
  static const _ttl = Duration(hours: 6);

  final Map<int, int> byAnilistId;
  final Map<int, int> byMalId;

  const DubFeed({required this.byAnilistId, required this.byMalId});

  static DubFeed? _cached;
  static DateTime? _loadedAt;
  static Future<DubFeed?>? _inFlight;

  static bool canMatch(Media media) =>
      media is AnilistMedia || media.malId != null;

  /// The newest dubbed episode of [media], null when it has no dub.
  int? latestEpisode(Media media) {
    final mal = media is AnilistMedia ? media.idMal : media.malId;
    final byMal = mal == null ? null : byMalId[mal];
    if (byMal != null || media is! AnilistMedia) return byMal;
    return byAnilistId[int.tryParse(media.id)];
  }

  static Future<DubFeed?> load() {
    final at = _loadedAt;
    if (at != null && DateTime.now().difference(at) < _ttl) {
      return Future.value(_cached);
    }
    return _inFlight ??= _fetch().whenComplete(() => _inFlight = null);
  }

  static Future<DubFeed?> _fetch() async {
    try {
      final res = await find<NetworkManager>().get(_feedUrl, decodeJson: false);
      if (!res.isOk) return _cached;
      final feed = await compute(parseDubFeed, res.data.toString());
      if (feed == null) return _cached;
      _loadedAt = DateTime.now();
      return _cached = feed;
    } catch (e, st) {
      logError('DubFeed', e, st);
      return _cached;
    }
  }
}

/// The feed has one entry per dubbed episode, so each title keeps its highest.
DubFeed? parseDubFeed(String body) {
  final decoded = jsonDecode(body);
  if (decoded is! List) return null;
  final byAnilistId = <int, int>{};
  final byMalId = <int, int>{};
  void keep(Map<int, int> map, Object? id, int episode) {
    if (id is! num) return;
    final key = id.toInt();
    final old = map[key];
    if (old == null || episode > old) map[key] = episode;
  }

  for (final entry in decoded) {
    if (entry is! Map<String, dynamic>) continue;
    final aired = (entry['episode'] as Map<String, dynamic>?)?['aired'];
    if (aired is! num) continue;
    keep(byAnilistId, entry['id'], aired.toInt());
    keep(byMalId, entry['idMal'], aired.toInt());
  }
  if (byAnilistId.isEmpty && byMalId.isEmpty) return null;
  return DubFeed(byAnilistId: byAnilistId, byMalId: byMalId);
}
