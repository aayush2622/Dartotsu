import '../../NetworkManager/NetworkManager.dart';
import '../../State/State.dart';

enum TrendzChart {
  anime('top-anime'),
  female('best-girl'),
  male('best-boy'),
  couple('couple-ship'),
  opening('op-theme-songs'),
  ending('ed-theme-songs');

  final String slug;

  const TrendzChart(this.slug);
}

class TrendzEntry {
  final int position;
  final int previously;
  final int peak;
  final int weeks;
  final int votes;
  final String name;
  final String sub;
  final String? image;

  const TrendzEntry({
    required this.position,
    this.previously = 0,
    this.peak = 0,
    this.weeks = 0,
    this.votes = 0,
    required this.name,
    this.sub = '',
    this.image,
  });

  int? get change => previously > 0 ? previously - position : null;

  bool get isNew => previously == 0 && weeks <= 1;
}

class TrendzWeek {
  final String name;
  final String season;
  final String week;
  final String date;
  final int votes;
  final List<TrendzEntry> entries;

  const TrendzWeek({
    required this.name,
    this.season = '',
    this.week = '',
    this.date = '',
    this.votes = 0,
    this.entries = const [],
  });
}

int? _int(Object? value) =>
    value is num ? value.toInt() : int.tryParse('${value ?? ''}');

TrendzWeek? parseTrendz(Object? json) {
  if (json is! List || json.isEmpty || json.first is! Map) return null;
  final chart = json.first as Map;
  final entries = <TrendzEntry>[];
  final isLegacy = chart['choices'] is List;
  final rawEntries = isLegacy
      ? chart['choices'] as List
      : (chart['entries'] as List? ?? const []);
  for (final c in rawEntries) {
    if (c is! Map) continue;
    if (isLegacy) {
      final images = c['images'] is Map ? c['images'] as Map : const {};
      entries.add(
        TrendzEntry(
          position: _int(c['position']) ?? 0,
          previously: _int(c['previously']) ?? 0,
          peak: _int(c['peak']) ?? 0,
          weeks: _int(c['weeksAtTopTen']) ?? 0,
          votes: _int(c['total']) ?? 0,
          name: '${c['name'] ?? ''}',
          sub: '${c['subText'] ?? c['nameAlt'] ?? ''}',
          image:
              (images['medium'] ?? images['large'] ?? images['small'])
                  as String?,
        ),
      );
      continue;
    }
    // The current animetrending.com API nests the chart subject by type.
    final subject = c['ship'] is Map
        ? c['ship'] as Map
        : c['character'] is Map
        ? c['character'] as Map
        : c['anime'] is Map
        ? c['anime'] as Map
        : c['music'] is Map
        ? c['music'] as Map
        : const {};
    final image =
        subject['image_medium_url'] ??
        subject['image_large_url'] ??
        subject['image_small_url'] ??
        subject['image_full_url'];
    entries.add(
      TrendzEntry(
        position: _int(c['rank_current']) ?? 0,
        previously: _int(c['last_position']) ?? 0,
        peak: _int(c['peak_position']) ?? 0,
        weeks: _int(c['top10_count']) ?? 0,
        votes: _int(c['total']) ?? 0,
        name: '${subject['name'] ?? ''}',
        sub: '${subject['subtext'] ?? ''}',
        image: image is String && image.isNotEmpty ? image : null,
      ),
    );
  }
  entries.sort((a, b) => a.position.compareTo(b.position));
  return TrendzWeek(
    name: '${chart['name'] ?? ''}',
    season: '${chart['season'] ?? ''}',
    week: '${chart['week_number'] ?? chart['week'] ?? ''}',
    date: '${chart['display_date'] ?? chart['date'] ?? ''}',
    votes: _int(chart['votes']) ?? 0,
    entries: entries,
  );
}

class AniTrendz {
  AniTrendz._();

  static const _base = 'https://www.animetrending.com/api/charts';
  static final _cache = <TrendzChart, (DateTime, TrendzWeek)>{};

  static Future<TrendzWeek> chart(
    TrendzChart chart, {
    bool force = false,
  }) async {
    final cached = _cache[chart];
    if (!force &&
        cached != null &&
        DateTime.now().difference(cached.$1) < const Duration(hours: 1)) {
      return cached.$2;
    }
    final res = await find<NetworkManager>().get('$_base/${chart.slug}');
    if (!res.isOk) throw StateError('AniTrendz HTTP ${res.statusCode}');
    final week = parseTrendz(res.data);
    if (week == null) throw StateError('AniTrendz returned no chart');
    _cache[chart] = (DateTime.now(), week);
    return week;
  }
}
