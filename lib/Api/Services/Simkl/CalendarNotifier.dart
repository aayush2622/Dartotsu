import 'dart:convert';

import '../../../Core/NetworkManager/NetworkManager.dart';
import '../../../Core/State/State.dart';
import '../../../Logger.dart';
import 'Data/Mapper.dart';

class SimklUpcomingRelease {
  final int simklId;
  final SimklKind kind;
  final String title;
  final int? episode;
  final DateTime airingAt;
  final String? finaleType;

  const SimklUpcomingRelease({
    required this.simklId,
    required this.kind,
    required this.title,
    this.episode,
    required this.airingAt,
    this.finaleType,
  });
}

/// Polls Simkl's public v2 calendar CDN files (`yesterday + next 33 days`,
/// refreshed every 6h) and matches upcoming TV, anime, and movie releases
/// against the user's watched/planned `simkl_id`s for client-side alerts.
class SimklCalendarNotifier {
  SimklCalendarNotifier._();

  static const _feeds = <(SimklKind, String)>[
    (SimklKind.tv, 'https://data.simkl.in/calendar/v2/tv.json'),
    (SimklKind.anime, 'https://data.simkl.in/calendar/v2/anime.json'),
    (
      SimklKind.movies,
      'https://data.simkl.in/calendar/v2/movie_release.json',
    ),
  ];

  static Future<List<SimklUpcomingRelease>> upcomingForIds(
    Set<int> subscribedSimklIds, {
    Duration window = const Duration(days: 33),
  }) async {
    if (subscribedSimklIds.isEmpty) return const [];
    final now = DateTime.now().toUtc();
    final cutoff = now.add(window);
    final out = <SimklUpcomingRelease>[];

    for (final (kind, url) in _feeds) {
      try {
        final res = await find<NetworkManager>().get(url, decodeJson: false);
        if (!res.isOk) continue;
        final decoded = jsonDecode(res.data.toString());
        if (decoded is! Map<String, dynamic>) continue;
        final meta = (decoded['metadata'] as Map?) ?? const {};
        final list = (decoded['calendar'] as List?) ?? const [];
        for (final raw in list) {
          if (raw is! Map) continue;
          final id = (raw['simkl_id'] as num?)?.toInt();
          if (id == null || !subscribedSimklIds.contains(id)) continue;
          final dateStr = raw['date']?.toString();
          if (dateStr == null || dateStr.isEmpty) continue;
          final at = DateTime.tryParse(dateStr)?.toUtc();
          if (at == null || at.isBefore(now) || at.isAfter(cutoff)) continue;
          final info = meta['$id'] as Map?;
          final title = (info?['title'] as String?) ?? '';
          final ep = ((raw['episode'] as Map?)?['episode'] as num?)?.toInt();
          out.add(
            SimklUpcomingRelease(
              simklId: id,
              kind: kind,
              title: title,
              episode: ep,
              airingAt: at.toLocal(),
              finaleType: raw['finale_type'] as String?,
            ),
          );
        }
      } catch (e, st) {
        logError('SimklCalendarNotifier', e, st);
      }
    }
    out.sort((a, b) => a.airingAt.compareTo(b.airingAt));
    return out;
  }
}
