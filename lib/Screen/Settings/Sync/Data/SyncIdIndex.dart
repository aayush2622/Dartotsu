import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'SyncModels.dart';

const _animeColumns = [
  SyncKey.anilist,
  SyncKey.mal,
  SyncKey.kitsu,
  SyncKey.simkl,
  SyncKey.animeplanet,
];

const _mangaColumns = [
  SyncKey.mangabaka,
  SyncKey.anilist,
  SyncKey.mal,
  SyncKey.mangaupdates,
  SyncKey.kitsu,
  SyncKey.animeplanet,
];

const _mangaExtras = 1;

int _slugKey(Object? slug) =>
    slug is String && slug.isNotEmpty ? syncSlugKey(slug) : 0;

const _utf8Json = Utf8Decoder(allowMalformed: true);
const _batchBytes = 256 * 1024;

Future<void> saveIdList(
  Stream<List<int>> body,
  String path, {
  Duration idle = const Duration(seconds: 60),
}) async {
  // Written in large pieces: the client cannot be slowed down, so chunks pile
  // up in memory when every small one waits for its own write.
  final file = await File(path).open(mode: FileMode.write);
  final batch = BytesBuilder();
  final chunks = StreamIterator(body);
  try {
    while (await chunks.moveNext().timeout(idle)) {
      batch.add(chunks.current);
      if (batch.length >= _batchBytes) await file.writeFrom(batch.takeBytes());
    }
    await file.writeFrom(batch.takeBytes());
  } finally {
    // Not awaited: cancelling a stalled stream may itself never finish.
    chunks.cancel().ignore();
    await file.close();
  }
}

List<int> buildIdListFiles(
  ({String path, String index, String slugs, bool anime}) job,
) {
  final list = compactIdListFile((path: job.path, anime: job.anime));
  if (list.flat.isEmpty) throw const FormatException('The list is empty');
  _writeJson(job.slugs, list.slugs);
  _writeJson(job.index, list.flat);
  return list.flat;
}

void _writeJson(String path, Object value) {
  final file = File(path).openSync(mode: FileMode.write);
  try {
    JsonUtf8Encoder(
      null,
      null,
      _batchBytes,
    ).startChunkedConversion(_FileSink(file)).add(value);
    file.flushSync();
  } finally {
    file.closeSync();
  }
}

class _FileSink implements Sink<List<int>> {
  final RandomAccessFile _file;

  const _FileSink(this._file);

  @override
  void add(List<int> data) => _file.writeFromSync(data);

  @override
  void close() {}
}

({List<int> flat, Map<String, String> slugs}) compactIdListFile(
  ({String path, bool anime}) job,
) {
  final flat = <int>[];
  final slugs = <String, String>{};
  final field = job.anime ? 'anime-planet_id' : 'anime_planet_id';
  for (final rows in _rowBatches(job.path)) {
    flat.addAll(job.anime ? compactAnimeIndex(rows) : compactMangaIndex(rows));
    slugs.addAll(_slugTable(rows, field));
  }
  return (flat: flat, slugs: slugs);
}

/// The rows of a file holding one JSON array, a few at a time: the manga list
/// is 100 MB of text and several times that once decoded.
Iterable<List> _rowBatches(String path) sync* {
  const quote = 0x22, backslash = 0x5C, comma = 0x2C;
  const open = 0x5B, close = 0x5D, openMap = 0x7B, closeMap = 0x7D;
  final json = _utf8Json.fuse(const JsonDecoder());
  final batch = BytesBuilder();
  List decode() {
    batch.addByte(close);
    return json.convert(batch.takeBytes()) as List;
  }

  final file = File(path).openSync();
  try {
    final buffer = Uint8List(_batchBytes);
    var depth = 0;
    var inString = false;
    var escaped = false;
    var done = false;
    for (var n = 0; (n = file.readIntoSync(buffer)) > 0;) {
      var start = 0;
      for (var i = 0; i < n; i++) {
        final b = buffer[i];
        if (inString) {
          if (escaped) {
            escaped = false;
          } else if (b == backslash) {
            escaped = true;
          } else if (b == quote) {
            inString = false;
          }
        } else if (depth == 0) {
          if (b == 0x20 || b == 0x0A || b == 0x0D || b == 0x09) continue;
          if (b != open || done) throw const FormatException('Not one list');
          depth = 1;
          start = i;
        } else if (b == quote) {
          inString = true;
        } else if (b == open || b == openMap) {
          depth++;
        } else if (b == close || b == closeMap) {
          if (--depth > 0) continue;
          batch.add(Uint8List.sublistView(buffer, start, i));
          yield decode();
          done = true;
        } else if (b == comma &&
            depth == 1 &&
            batch.length + i - start >= _batchBytes) {
          batch.add(Uint8List.sublistView(buffer, start, i));
          yield decode();
          batch.addByte(open);
          start = i + 1;
        }
      }
      if (depth > 0) batch.add(Uint8List.sublistView(buffer, start, n));
    }
    if (!done) throw const FormatException('The list is cut short');
  } finally {
    file.closeSync();
  }
}

Map<String, String> _slugTable(List rows, String field) {
  final out = <String, String>{};
  for (final r in rows) {
    if (r is! Map) continue;
    final slug = r[field];
    if (slug is String && slug.isNotEmpty) out['${syncSlugKey(slug)}'] = slug;
  }
  return out;
}

List<int> compactAnimeIndex(List rows) {
  final out = <int>[];
  for (final r in rows) {
    if (r is! Map) continue;
    final row = [
      for (final c in const ['anilist_id', 'mal_id', 'kitsu_id', 'simkl_id'])
        r[c] is int ? r[c] as int : 0,
      _slugKey(r['anime-planet_id']),
    ];
    if (row.where((v) => v > 0).length < 2) continue;
    out.addAll(row);
  }
  return out;
}

List<int> compactMangaIndex(List rows) {
  final out = <int>[];
  for (final r in rows) {
    if (r is! Map) continue;
    final ids = [
      for (final c in const [
        'mangabaka_id',
        'anilist_id',
        'mal_id',
        'mangaupdates_id',
        'kitsu_id',
      ])
        r[c] is int ? r[c] as int : 0,
      _slugKey(r['anime_planet_id']),
    ];
    if (ids.where((v) => v > 0).length < 2) continue;
    final chapters = r['total_chapters'];
    out
      ..addAll(ids)
      ..add(chapters is num && chapters > 0 ? chapters.floor() : 0);
  }
  return out;
}

Object? _decodeFile(String path) =>
    _utf8Json.fuse(const JsonDecoder()).convert(File(path).readAsBytesSync());

List<int> decodeIndexFile(String path) {
  final flat = _decodeFile(path);
  if (flat is! List || flat.isEmpty || flat.any((v) => v is! int)) {
    throw const FormatException('Not an id index');
  }
  return flat.cast<int>();
}

Map<String, String> decodeSlugFile(String path) {
  final slugs = _decodeFile(path);
  if (slugs is! Map || slugs.values.any((v) => v is! String)) {
    throw const FormatException('Not a slug table');
  }
  return slugs.cast<String, String>();
}

class SyncIdIndex {
  final List<int> _flat;
  final List<String> _columns;
  final int _extras;
  late final Map<String, Map<int, int>> _by = _build();

  SyncIdIndex(this._flat, {List<String>? columns, bool anime = true})
    : _columns = columns ?? (anime ? _animeColumns : _mangaColumns),
      _extras = columns == null && !anime ? _mangaExtras : 0;

  int get _stride => _columns.length + _extras;

  List<int> get flat => _flat;
  List<String> get columns => _columns;

  int get rows => _flat.length ~/ _stride;

  Map<String, Map<int, int>> _build() {
    final by = {for (final c in _columns) c: <int, int>{}};
    for (var row = 0; row < rows; row++) {
      for (var c = 0; c < _columns.length; c++) {
        final v = _flat[row * _stride + c];
        if (v > 0) by[_columns[c]]!.putIfAbsent(v, () => row);
      }
    }
    return by;
  }

  Map<String, int> expand(Map<String, int> ids, {String? prefer}) {
    final order = [
      ?prefer,
      for (final c in _columns)
        if (c != prefer) c,
    ];
    for (final c in order) {
      final id = ids[c];
      final row = id == null ? null : _by[c]?[id];
      if (row == null) continue;
      final out = {...ids};
      for (var i = 0; i < _columns.length; i++) {
        final v = _flat[row * _stride + i];
        if (v > 0) out.putIfAbsent(_columns[i], () => v);
      }
      return out;
    }
    return ids;
  }

  int? chaptersOf(String service, int id) {
    if (_extras == 0) return null;
    final row = _by[service]?[id];
    if (row == null) return null;
    final value = _flat[row * _stride + _columns.length];
    return value > 0 ? value : null;
  }
}
