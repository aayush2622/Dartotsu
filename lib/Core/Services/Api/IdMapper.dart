import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:rhttp/rhttp.dart' show CancelToken;

import '../../../Api/Services/Anilist/Auth.dart';
import '../../../Logger.dart';
import '../../../Screen/Detail/Watch/Data/EpisodeMeta.dart';
import '../../../Screen/Detail/Watch/Data/Media/MediaRecord.dart';
import '../../../Screen/Detail/Watch/Data/Providers/AniZip.dart';

import 'package:dartotsu_extension_bridge/toolkit.dart';

import '../../../Screen/Player/Engine/OnlineSubtitles.dart';
import '../../../Screen/Settings/Sync/Data/SyncIdIndex.dart';
import '../../../Screen/Settings/Sync/Data/SyncModels.dart';
import '../../../Utils/Lru.dart';
import '../../NetworkManager/NetworkManager.dart';
import '../../Preferences/StorageManager.dart';
import '../../State/State.dart';
import '../MediaServiceController.dart';
import '../Model/Media.dart';
import 'IdListFiles.dart';

const _animeSource =
    'https://raw.githubusercontent.com/Fribb/anime-lists/master/anime-list-mini.json';
const _mangaSource =
    'https://raw.githubusercontent.com/itsmechinmoy/dartotsu_manga_mapper/main/manga-list-mini.json';
const _maxAge = Duration(days: 7);
const _responseLimit = Duration(seconds: 60);
const _parseLimit = Duration(minutes: 5);
const _warmLimit = Duration(minutes: 15);

class IdMapper {
  IdMapper._();

  static final _loaded = <bool, SyncIdIndex>{};
  static final _loading = <bool, Future<SyncIdIndex>>{};
  static final _learned = <bool, Map<String, Map<int, Map<String, int>>>>{
    true: {},
    false: {},
  };
  static final _memo = Lru<String, MetaIds>(120);
  static final _pending = <String, Future<MetaIds>>{};
  static final _tried = <String>{};

  static void warm() => unawaited(_warm());

  static Future<void> _warm() async {
    for (final anime in const [true, false]) {
      try {
        await index(anime: anime).timeout(_warmLimit);
      } catch (e) {
        logger('Id mapper warm-up failed: $e', tag: 'IDMAP');
      }
    }
  }

  static Future<SyncIdIndex> index({bool anime = true, bool force = false}) {
    final ready = _loaded[anime];
    if (ready != null && !force) return Future.value(ready);
    return _loading[anime] ??= _load(anime, force).whenComplete(() {
      // Block body: remove() returns this future, which would wait on itself.
      _loading.remove(anime);
    });
  }

  static Future<Directory> _dir() async =>
      (await StorageManager.getDirectory(subPath: 'sync'))!;

  static Future<IdListFiles> _files(bool anime) async {
    final dir = await _dir();
    for (final old in const [
      'manga-ids.json',
      'manga-ids-2.json',
      'anime-ids.json',
    ]) {
      unawaited(IdListFiles.drop(File(p.join(dir.path, old))));
    }
    return IdListFiles(dir.path, anime: anime);
  }

  static final _slugs = <bool, Map<String, String>>{};

  static Future<String?> animePlanetSlug(int key, {required bool anime}) async {
    var table = _slugs[anime];
    if (table == null) {
      await index(anime: anime);
      final file = (await _files(anime)).slugs;
      table = await _readSlugs(file);
      if (table == null) {
        await index(anime: anime, force: true);
        table = await _readSlugs(file);
      }
      _slugs[anime] = table ??= {};
    }
    return table['$key'];
  }

  static Future<Map<String, String>?> _readSlugs(File file) async {
    if (!await file.exists()) return null;
    try {
      return await compute(decodeSlugFile, file.path);
    } on FormatException catch (e) {
      logger(
        'Id mapper slug table is damaged: ${e.message}',
        logLevel: LogLevel.error,
        tag: 'IDMAP',
      );
      await IdListFiles.drop(file);
      return null;
    }
  }

  static Future<SyncIdIndex> _load(bool anime, bool force) async {
    final watch = Stopwatch()..start();
    final files = await _files(anime);
    final file = files.index;
    await files.sweep();
    final download =
        force ||
        !await file.exists() ||
        DateTime.now().difference(await file.lastModified()) > _maxAge;
    if (download) {
      final flat = await _download(files);
      if (flat != null) return _ready(anime, flat, 'downloaded', watch);
    }
    if (await file.exists()) {
      try {
        final flat = await compute(
          decodeIndexFile,
          file.path,
        ).timeout(_parseLimit);
        return _ready(anime, flat, 'read from cache', watch);
      } on FormatException catch (e) {
        logger(
          'Id mapper (${anime ? 'anime' : 'manga'}) cache is damaged:'
          ' ${e.message}',
          logLevel: LogLevel.error,
          tag: 'IDMAP',
        );
        await IdListFiles.drop(file);
        final flat = download ? null : await _download(files);
        if (flat != null) return _ready(anime, flat, 'downloaded', watch);
      }
    }
    throw SyncFatal(
      'Could not download the ${anime ? 'anime' : 'manga'} ID mapping',
    );
  }

  static Future<List<int>?> _download(IdListFiles files) async {
    final cancel = CancelToken();
    try {
      final res = await find<NetworkManager>()
          .stream(
            files.anime ? _animeSource : _mangaSource,
            cancelToken: cancel,
          )
          .timeout(_responseLimit);
      if (res.statusCode != 200) {
        throw HttpException('HTTP ${res.statusCode}');
      }
      final flat = await files.install(res.body, parseLimit: _parseLimit);
      _slugs.remove(files.anime);
      return flat;
    } catch (e) {
      // Also stops a stalled request or a body nobody reads any more.
      cancel.cancel().ignore();
      logger(
        'Id mapper (${files.anime ? 'anime' : 'manga'}) download failed: $e',
        logLevel: LogLevel.error,
        tag: 'IDMAP',
      );
      return null;
    }
  }

  static SyncIdIndex _ready(
    bool anime,
    List<int> flat,
    String how,
    Stopwatch watch,
  ) {
    final index = _loaded[anime] = SyncIdIndex(flat, anime: anime);
    logger(
      'Id mapper (${anime ? 'anime' : 'manga'}) $how: ${index.rows} rows'
      ' in ${watch.elapsedMilliseconds} ms',
      tag: 'IDMAP',
    );
    return index;
  }

  static void learn(Map<String, int> ids, {required bool anime}) {
    final known = ids.entries.where((e) => e.value > 0).toList();
    if (known.length < 2) return;
    final table = _learned[anime]!;
    final merged = <String, int>{for (final e in known) e.key: e.value};
    for (final e in known) {
      final old = table[e.key]?[e.value];
      if (old != null) {
        for (final o in old.entries) {
          merged.putIfAbsent(o.key, () => o.value);
        }
      }
    }
    for (final e in merged.entries) {
      (table[e.key] ??= {})[e.value] = merged;
    }
  }

  static void learnItems(Iterable<SyncItem> items, {required bool anime}) {
    for (final item in items) {
      learn(item.ids, anime: anime);
    }
  }

  static Map<String, int> _withLearned(Map<String, int> ids, bool anime) {
    final table = _learned[anime]!;
    if (table.isEmpty) return ids;
    for (final e in ids.entries.toList()) {
      final hit = table[e.key]?[e.value];
      if (hit == null) continue;
      final out = {...ids};
      for (final o in hit.entries) {
        out.putIfAbsent(o.key, () => o.value);
      }
      return out;
    }
    return ids;
  }

  static Future<Map<String, int>> expand(
    Map<String, int> ids, {
    required bool anime,
    String? prefer,
  }) async {
    var out = ids;
    try {
      out = (await index(anime: anime)).expand(ids, prefer: prefer);
    } catch (e) {
      logger(
        'Id mapper expand failed: $e',
        logLevel: LogLevel.error,
        tag: 'IDMAP',
      );
    }
    return _withLearned(out, anime);
  }

  static String _key(MediaService service, Media media, Set<String> need) =>
      'ids/${service.id}/${media.id}/${(need.toList()..sort()).join(',')}';

  static Future<MetaIds> resolve(
    MediaService service,
    Media media, {
    Set<String> need = const {},
  }) {
    final key = _key(service, media, need);
    final hit = _memo[key];
    if (hit != null) return Future.value(hit.copy());
    return (_pending[key] ??= _lookup(service, media, need, key).whenComplete(
      () {
        _pending.remove(key);
      },
    )).then((ids) => ids.copy());
  }

  static Future<int?> resolveKey(
    MediaService service,
    Media media,
    String key,
  ) async => (await resolve(service, media, need: {key}))[key];

  static List<MediaService> get _services =>
      find<MediaServiceController>().services;

  static Future<MetaIds> _lookup(
    MediaService service,
    Media media,
    Set<String> need,
    String key,
  ) async {
    final anime = media.isAnime || media.id.startsWith('anime/');
    final record = MediaRecords.of(service, media);
    final ids = MetaIds.fromJson(
      Map<String, dynamic>.from(record.ids),
      anime: anime,
    );
    final before = jsonEncode(ids.toJson());
    final first = !ids.known;
    if (first || need.any((k) => ids[k] == null)) {
      await _gatherLocal(service, media, ids, anime);
      final enough = need.isNotEmpty && need.every((k) => ids[k] != null);
      if (!enough) {
        await _gatherRemote(service, media, ids, anime, first);
        await _fill(service, media, ids, {
          ...need,
          if (first) anime ? SyncKey.simkl : SyncKey.mangabaka,
        }, anime);
      }
    }
    final after = jsonEncode(ids.toJson());
    if (ids.known && after != before) {
      logger('Ids ${service.id}/${media.id} -> $after', tag: 'IDMAP');
      record.ids = Map<String, Object?>.from(ids.toJson());
      MediaRecords.save(service, media);
    }
    learn(ids.syncIds(), anime: anime);
    if (need.every((k) => ids[k] != null)) _memo[key] = ids;
    return ids;
  }

  static Future<void> _gatherLocal(
    MediaService service,
    Media media,
    MetaIds ids,
    bool anime,
  ) async {
    var map = <String, int>{...ids.syncIds()};
    final adapter = service.syncAdapter;
    if (adapter != null) {
      map = {...adapter.idsOf(media), ...map};
      adapter.contributeIds(media, ids);
    }
    map = await expand(map, anime: anime, prefer: adapter?.key);
    ids.merge(map);
    ids.mal ??= media.malId;
  }

  static Future<void> _gatherRemote(
    MediaService service,
    Media media,
    MetaIds ids,
    bool anime,
    bool first,
  ) async {
    final adapter = service.syncAdapter;
    if (adapter != null && ids.anilist == null && ids.mal == null) {
      try {
        final map = await expand(
          {...ids.syncIds(), ...await adapter.foreignIds(media)},
          anime: anime,
          prefer: adapter.key,
        );
        ids.merge(map);
        ids.mal ??= media.malId;
      } catch (e) {
        logger(
          'Id mapper foreignIds failed: $e',
          logLevel: LogLevel.error,
          tag: 'IDMAP',
        );
      }
    }
    if (!first) return;
    if (!ids.known) await _byTitle(media, ids, anime);
    if (anime &&
        (ids.anilist != null || ids.mal != null) &&
        (ids.anilist == null ||
            ids.mal == null ||
            ids.kitsu == null ||
            ids.simkl == null ||
            ids.imdb == null)) {
      final mapped = parseAniZipIds(await AniZipProvider.load(ids));
      ids
        ..anilist ??= mapped.anilist
        ..mal ??= mapped.mal
        ..kitsu ??= mapped.kitsu
        ..simkl ??= mapped.simkl
        ..tvdb ??= mapped.tvdb
        ..tmdb ??= mapped.tmdb
        ..imdb ??= mapped.imdb;
    }
    if (!anime && !ids.known && media.mainName.isNotEmpty) {
      ids.imdb = await imdbIdFor(
        media.mainName,
        movie: media.format == 'MOVIE',
      );
    }
  }

  static Future<void> _fill(
    MediaService service,
    Media media,
    MetaIds ids,
    Set<String> want,
    bool anime,
  ) async {
    for (final key in want) {
      if (ids[key] != null || !ids.known) continue;
      final tag = '${service.id}/${media.id}/$key';
      if (!_tried.add(tag)) continue;
      final owner = _services
          .map((s) => s.syncAdapter)
          .where(
            (a) =>
                a != null &&
                a.key == key &&
                a.canResolve &&
                a.supports(anime: anime),
          )
          .firstOrNull;
      if (owner == null) continue;
      for (final from in owner.resolveKeys) {
        final ref = ids[from];
        if (ref == null) continue;
        try {
          final (found, _) = await owner.resolveBy(from, [ref], anime: anime);
          final native = found[ref];
          if (native != null) {
            ids[key] = native;
            break;
          }
        } catch (e) {
          logger(
            'Id mapper $key lookup failed: $e',
            logLevel: LogLevel.error,
            tag: 'IDMAP',
          );
        }
      }
    }
  }

  static Future<void> _byTitle(Media media, MetaIds ids, bool anime) async {
    final names = <String?>[
      media.name,
      media.nameRomaji,
      media.userPreferredName,
      ...media.synonyms,
    ].where((n) => n != null && n.trim().isNotEmpty).toList();
    final term = media.nameRomaji?.trim().isNotEmpty == true
        ? media.nameRomaji!
        : media.mainName;
    if (term.isEmpty) return;
    try {
      final data = await anilistAuth.client.query(
        '''
query (\$search: String) {
  Page(perPage: 8) {
    media(search: \$search, type: ${anime ? 'ANIME' : 'MANGA'}) {
      id idMal synonyms title { romaji english native }
    }
  }
}''',
        variables: {'search': term},
        useToken: false,
        showErrors: false,
      );
      final list = data['Page']?['media'];
      if (list is! List) return;
      Map? best;
      var bestScore = 0;
      for (final item in list) {
        if (item is! Map) continue;
        final title = item['title'] as Map?;
        final score = bestTitleRatio(
          [
            title?['romaji'],
            title?['english'],
            title?['native'],
            ...((item['synonyms'] as List?) ?? const []),
          ].map((e) => e as String?),
          names,
        );
        if (score > bestScore) {
          bestScore = score;
          best = item;
        }
      }
      if (best != null && bestScore >= 85) {
        ids
          ..anilist = (best['id'] as num?)?.toInt()
          ..mal = (best['idMal'] as num?)?.toInt();
      }
    } catch (e) {
      logger(
        'Id mapper title lookup failed: $e',
        logLevel: LogLevel.error,
        tag: 'IDMAP',
      );
    }
  }

  static int? cachedChapters(String service, String mediaId) {
    final id = int.tryParse(mediaId.split('/').last);
    return id == null ? null : _loaded[false]?.chaptersOf(service, id);
  }
}
