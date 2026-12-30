part of '../Queries.dart';

extension on AnilistQueries {
  List<SectionJob> _homeJobs() {
    final id = userId();
    if (id == null) return const [];

    final plannedSort = _plannedSort(listPrefs());
    final layout = AnilistPref.homeLayout.value;
    final sections = layout.entries
        .where((e) => e.value && e.key != kHiddenMediaTitle)
        .map((e) => e.key)
        .where(_isHomeSection)
        .toList();
    final sequel = layout[_missingSequelTitle] == true
        ? _missingSequelJob(id)
        : null;
    if (sections.isEmpty) return [?sequel];

    final hidden = <String, Media>{};

    SectionJob job(List<String> wanted) => () async {
      final gql = _homeQuery(wanted, id, plannedSort);
      final chunk = await _parseSections('{$gql}', wanted);

      for (final media in chunk.remove(kHiddenMediaTitle) ?? const <Media>[]) {
        hidden[media.id] = media;
      }
      if (hidden.isNotEmpty) {
        final touched = {
          ...anilistContinueOrder.read(anime: true),
          ...anilistContinueOrder.read(anime: false),
        };
        chunk[kHiddenMediaTitle] = hidden.values.toList()
          ..sort(
            (a, b) => _lastModified(b, touched) - _lastModified(a, touched),
          );
      }
      return chunk;
    };

    if (AnilistPref.queryLoadMode.value == QueryLoadMode.stacked) {
      return [job(sections), ?sequel];
    }
    return [
      for (var i = 0; i < sections.length; i += 2)
        job(sections.sublist(i, min(i + 2, sections.length))),
      ?sequel,
    ];
  }

  Future<Map<String, List<Media>>> _parseSections(
    String gql,
    List<String> sections,
  ) async => compute(_parseHome, {
    'body': await client.queryRaw(gql),
    'sections': sections,
    'removeList': AnilistPref.removeList.value,
    'hidePrivate': AnilistPref.hidePrivate.value,
    'excludeList': AnilistPref.excludeListActive,
    'continueAnime': anilistContinueOrder.read(anime: true),
    'continueManga': anilistContinueOrder.read(anime: false),
  });
}

String _plannedSort(({String rowOrder, String titleLanguage}) prefs) =>
    switch (prefs.rowOrder) {
      'title' =>
        prefs.titleLanguage.startsWith('ROMAJI')
            ? 'MEDIA_TITLE_ROMAJI'
            : prefs.titleLanguage.startsWith('NATIVE')
            ? 'MEDIA_TITLE_NATIVE'
            : 'MEDIA_TITLE_ENGLISH',
      'id' => 'ADDED_TIME_DESC',
      'score' => 'SCORE_DESC',
      _ => 'UPDATED_TIME_DESC',
    };

const _homeSections = {
  'Continue Watching',
  'Continue Reading',
  'Planned Anime',
  'Planned Manga',
  'Favourite Anime',
  'Favourite Manga',
  'Recommended',
};

bool _isHomeSection(String section) => _homeSections.contains(section);

// AniList caps query complexity at 500. Status lists are fetched once per
// media type and filtered locally so the stacked home query stays under it.
String _homeQuery(List<String> sections, int userId, String plannedSort) {
  final parts = <String>[];
  if (sections.contains('Continue Watching') ||
      sections.contains('Planned Anime')) {
    parts.add(
      'animeLists: ${_allStatusLists(userId, 'ANIME', sort: plannedSort)}',
    );
  }
  if (sections.contains('Continue Reading') ||
      sections.contains('Planned Manga')) {
    parts.add(
      'mangaLists: ${_allStatusLists(userId, 'MANGA', sort: plannedSort)}',
    );
  }
  if (sections.contains('Favourite Anime')) {
    parts.add('favoriteAnime: ${_favourites(userId, anime: true)}');
  }
  if (sections.contains('Favourite Manga')) {
    parts.add('favoriteManga: ${_favourites(userId, anime: false)}');
  }
  if (sections.contains('Recommended')) {
    parts
      ..add('recommended: ${_recommendationsQuery()}')
      ..add(
        "recommendedAnime: ${_statusList(userId, 'ANIME', 'PLANNING', sort: 'MEDIA_POPULARITY_DESC')}",
      )
      ..add("recommendedManga: ${_statusList(userId, 'MANGA', 'PLANNING')}");
  }
  return parts.join('\n');
}

Map<String, List<Media>> _parseHome(Map<String, dynamic> args) {
  final data = anilistData(args['body'] as String);
  final sections = (args['sections'] as List).cast<String>();
  final removeList = (args['removeList'] as List).cast<String>().toSet();
  final hidePrivate = args['hidePrivate'] as bool;
  final excludeList = args['excludeList'] as bool;
  final out = <String, List<Media>>{};
  final hidden = <Media>[];

  List<Media> keep(List<Media> input) {
    final kept = <Media>[];
    for (final media in input) {
      if (removeList.contains(media.id) ||
          (hidePrivate && media.isListPrivate)) {
        hidden.add(media);
      } else {
        kept.add(media);
      }
    }
    return kept;
  }

  for (final section in sections) {
    final media = switch (section) {
      'Continue Watching' => _continueMedia(
        data,
        'animeLists',
        (args['continueAnime'] as Map).cast<String, int>(),
      ),
      'Continue Reading' => _continueMedia(
        data,
        'mangaLists',
        (args['continueManga'] as Map).cast<String, int>(),
      ),
      'Planned Anime' => _homeCollectionMedia(
        data['animeLists'],
        statuses: const {'PLANNING'},
      ),
      'Planned Manga' => _homeCollectionMedia(
        data['mangaLists'],
        statuses: const {'PLANNING'},
      ),
      'Favourite Anime' => _favouriteMedia(data['favoriteAnime'], anime: true),
      'Favourite Manga' => _favouriteMedia(data['favoriteManga'], anime: false),
      'Recommended' => _recommended(data, newOnly: excludeList),
      _ => const <Media>[],
    };
    out[section] = keep(media);
  }

  if (hidden.isNotEmpty) out[kHiddenMediaTitle] = hidden;
  return anilistNonEmpty(out);
}

int _lastModified(Media media, Map<String, int> touched) {
  final local = touched[media.id] ?? 0;
  final remote = media.userUpdatedAt ?? 0;
  return local > remote ? local : remote;
}

List<Media> _continueMedia(
  Map<String, dynamic> data,
  String collection,
  Map<String, int> touched,
) {
  final byId = <String, Media>{};
  for (final media in _homeCollectionMedia(
    data[collection],
    statuses: const {'CURRENT', 'REPEATING'},
  )) {
    media.cameFromContinue = true;
    byId[media.id] = media;
  }

  return byId.values.toList()
    ..sort((a, b) => _lastModified(b, touched) - _lastModified(a, touched));
}

List<Media> _homeCollectionMedia(Object? collection, {Set<String>? statuses}) {
  final out = <Media>[];
  final lists =
      ((collection as Map<String, dynamic>?)?['lists'] as List?) ?? const [];
  for (final list in lists.cast<Map<String, dynamic>>()) {
    if (list['isCustomList'] == true) continue;
    final entries = ((list['entries'] as List?) ?? const [])
        .cast<Map<String, dynamic>>();
    for (final entry in entries) {
      if (entry['media'] == null) continue;
      if (statuses != null && !statuses.contains(entry['status'])) continue;
      out.add(mapAnilistListEntry(entry));
    }
  }
  return out;
}

List<Media> _favouriteMedia(Object? user, {required bool anime}) {
  final edges =
      ((user as Map<String, dynamic>?)?['favourites']
              as Map<String, dynamic>?)?[anime ? 'anime' : 'manga']
          as Map<String, dynamic>?;
  return ((edges?['edges'] as List?) ?? const [])
      .cast<Map<String, dynamic>>()
      .map((e) => e['node'] as Map<String, dynamic>?)
      .whereType<Map<String, dynamic>>()
      .map((n) => mapAnilistMedia(n)..isFav = true)
      .toList();
}

List<Media> _recommended(Map<String, dynamic> data, {bool newOnly = false}) {
  final byId = <String, Media>{};
  final recs =
      ((data['recommended'] as Map<String, dynamic>?)?['recommendations']
          as List?) ??
      const [];
  for (final rec in recs.cast<Map<String, dynamic>>()) {
    final node = rec['mediaRecommendation'] as Map<String, dynamic>?;
    if (node == null) continue;
    final media = mapAnilistMedia(node);
    if (newOnly && media.userStatus != null) continue;
    byId[media.id] = media;
  }
  if (!newOnly) {
    for (final media in [
      ...anilistCollectionMedia(
        data['recommendedAnime'] as Map<String, dynamic>?,
      ),
      ...anilistCollectionMedia(
        data['recommendedManga'] as Map<String, dynamic>?,
      ),
    ]) {
      if (media.status == 'RELEASING' || media.status == 'FINISHED') {
        byId[media.id] = media;
      }
    }
  }
  return byId.values.toList()
    ..sort((a, b) => (b.meanScore ?? 0).compareTo(a.meanScore ?? 0));
}

String _allStatusLists(
  int userId,
  String type, {
  String sort = 'UPDATED_TIME_DESC',
}) =>
    '''
MediaListCollection(userId: $userId, type: $type, sort: $sort) {
    lists { isCustomList entries { progress private score(format: POINT_100) status updatedAt media { $anilistMediaFragment } } }
  }''';

String _statusList(
  int userId,
  String type,
  String status, {
  String sort = 'UPDATED_TIME_DESC',
}) =>
    '''
MediaListCollection(userId: $userId, type: $type, status: $status, sort: $sort) {
    lists { entries { progress private score(format: POINT_100) status updatedAt media { $anilistMediaFragment } } }
  }''';

String _favourites(int userId, {required bool anime}) =>
    '''
User(id: $userId) {
    favourites {
      ${anime ? 'anime' : 'manga'}(page: 1) {
        edges { favouriteOrder node { $anilistMediaFragment } }
      }
    }
  }''';

String _recommendationsQuery() =>
    '''
Page(page: 1, perPage: 30) {
    recommendations(sort: RATING_DESC, onList: true) {
      rating
      mediaRecommendation { $anilistMediaFragment }
    }
  }''';
