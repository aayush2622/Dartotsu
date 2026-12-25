import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:xml/xml.dart';

import '../../Api/Services/Anilist/Data/Media.dart';
import '../../Core/Services/Api/IdMapper.dart';
import '../../Core/Services/MediaServiceController.dart';
import '../../Core/Services/Model/Date.dart';
import '../../Core/Services/Model/Media.dart';
import '../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../Core/State/State.dart';
import '../../Logger.dart';
import '../../Utils/Functions/SnackBar.dart';
import '../../Widgets/Components/ChoiceSheet.dart';
import 'Sync/Data/SyncModels.dart';

enum _Format { xmlAnime, xmlManga, json, tarGz }

Future<void> showExportListSheet(BuildContext context) async {
  final service = find<MediaServiceController>().currentService.value;
  final queries = service.getQueries;
  if (queries == null) {
    return snackString(getString.exportListUnsupported(service.name));
  }

  final types = service.feedTypes;
  final options = [
    if (types.isEmpty || types.contains(MediaType.anime))
      ChoiceOption(_Format.xmlAnime, getString.exportListXmlAnime),
    if (types.isEmpty ||
        types.contains(MediaType.manga) ||
        types.contains(MediaType.novel))
      ChoiceOption(_Format.xmlManga, getString.exportListXmlManga),
    ChoiceOption(_Format.json, getString.exportListJson),
    ChoiceOption(_Format.tarGz, getString.exportListArchive),
  ];
  final format = await showChoiceSheet<_Format>(
    context,
    title: getString.exportList,
    icon: Icons.file_download_outlined,
    selected: options.first.value,
    options: options,
  );
  if (format == null) return;

  try {
    snackString(getString.exportListLoading(service.name));
    final anime = service.hasVideo && format != _Format.xmlManga
        ? await _entries(queries, anime: true)
        : <Media>[];
    final manga = service.hasReading && format != _Format.xmlAnime
        ? await _entries(queries, anime: false)
        : <Media>[];

    // Some libraries also hold films and shows, which MAL XML cannot carry.
    final kind = service.listKinds.where((k) => k.id == 'anime').firstOrNull;
    final malAnime = kind == null ? anime : anime.where(kind.test).toList();

    final count = switch (format) {
      _Format.xmlAnime => malAnime.length,
      _Format.xmlManga => manga.length,
      _ => anime.length + manga.length,
    };
    if (count == 0) return snackString(getString.exportListEmpty);

    final malIds = {
      ...await _malIds(service, anime, anime: true),
      ...await _malIds(service, manga, anime: false),
    };
    final ext = switch (format) {
      _Format.xmlAnime || _Format.xmlManga => 'xml',
      _Format.json => 'json',
      _Format.tarGz => 'tar.gz',
    };
    final kindName = switch (format) {
      _Format.xmlAnime => '-anime',
      _Format.xmlManga => '-manga',
      _ => '',
    };
    final date = DateTime.now().toIso8601String().split('T').first;
    final fileName = 'dartotsu-${service.id}$kindName-$date.$ext';

    final saved = await FilePicker.saveFile(
      dialogTitle: getString.exportList,
      fileName: fileName,
      bytes: _buildBytes(format, service, anime, malAnime, manga, malIds),
    );
    if (saved == null) return;
    snackString(getString.exportListDone(count, fileName));
  } catch (e, st) {
    logError('ExportList', e, st);
    snackString(getString.exportListFailed('$e'));
  }
}

// Favourites holds off-list titles too, which MAL would import as planned.
Future<List<Media>> _entries(Queries queries, {required bool anime}) async {
  final byId = <String, Media>{};
  final sections = await queries.getMediaLists(anime: anime);
  for (final list in sections.values) {
    for (final m in list) {
      if (m.userStatus != null) byId.putIfAbsent(m.id, () => m);
    }
  }
  return byId.values.toList();
}

Future<Map<String, int>> _malIds(
  MediaService service,
  List<Media> entries, {
  required bool anime,
}) async {
  final adapter = service.syncAdapter;
  final out = <String, int>{};
  for (final m in entries) {
    var id = m is AnilistMedia ? m.idMal : m.malId;
    if (id == null && adapter != null) {
      final ids = await IdMapper.expand(
        adapter.idsOf(m),
        anime: anime,
        prefer: adapter.key,
      );
      id = ids[SyncKey.mal];
    }
    if (id != null && id > 0) out[m.id] = id;
  }
  return out;
}

Uint8List _buildBytes(
  _Format format,
  MediaService service,
  List<Media> anime,
  List<Media> malAnime,
  List<Media> manga,
  Map<String, int> malIds,
) {
  String xml(List<Media> entries, {required bool isAnime}) =>
      _buildMalXml(service, entries, malIds, isAnime: isAnime);

  switch (format) {
    case _Format.xmlAnime:
      return utf8.encode(xml(malAnime, isAnime: true));
    case _Format.xmlManga:
      return utf8.encode(xml(manga, isAnime: false));
    case _Format.json:
      return utf8.encode(_buildJson(service, anime, manga, malIds));
    case _Format.tarGz:
      final archive = Archive();
      void addText(String name, String text) {
        final data = utf8.encode(text);
        archive.addFile(ArchiveFile(name, data.length, data));
      }

      addText('list.json', _buildJson(service, anime, manga, malIds));
      if (malAnime.isNotEmpty) {
        addText('anime.xml', xml(malAnime, isAnime: true));
      }
      if (manga.isNotEmpty) addText('manga.xml', xml(manga, isAnime: false));
      return const GZipEncoder().encodeBytes(TarEncoder().encodeBytes(archive));
  }
}

String _buildJson(
  MediaService service,
  List<Media> anime,
  List<Media> manga,
  Map<String, int> malIds,
) => const JsonEncoder.withIndent('  ').convert({
  'service': service.id,
  'exportedAt': DateTime.now().toIso8601String(),
  'anime': [for (final m in anime) _entryMap(m, malIds[m.id])],
  'manga': [for (final m in manga) _entryMap(m, malIds[m.id])],
});

Map<String, dynamic> _entryMap(Media m, int? malId) => {
  'id': m.id,
  'malId': malId,
  'title': m.mainName,
  'romaji': m.nameRomaji,
  'format': m.format,
  'status': m.userStatus,
  'progress': m.userProgress ?? 0,
  'total': m.totalUnits,
  'volumes': m.userVolume,
  'totalVolumes': m.totalVolumes,
  'score': m.userScore ?? 0,
  'repeat': m.userRepeat,
  'notes': m.notes,
  'private': m.isListPrivate,
  'favourite': m.isFav,
  'startedAt': _fmtDate(m.userStartedAt),
  'completedAt': _fmtDate(m.userCompletedAt),
  'updatedAt': m.userUpdatedAt,
  'shareLink': m.shareLink,
  if (m is AnilistMedia && m.inCustomListsOf.isNotEmpty)
    'customLists': [
      for (final e in m.inCustomListsOf.entries)
        if (e.value) e.key,
    ],
};

String _buildMalXml(
  MediaService service,
  List<Media> entries,
  Map<String, int> malIds, {
  required bool isAnime,
}) {
  final totals = <String, int>{};
  for (final m in entries) {
    final status = _malStatus(m.userStatus, isAnime);
    totals[status] = (totals[status] ?? 0) + 1;
  }
  String total(String? status) => '${totals[_malStatus(status, isAnime)] ?? 0}';

  final builder = XmlBuilder();
  builder.processing('xml', 'version="1.0" encoding="UTF-8"');
  builder.comment(
    '\n Created by XML Export feature at Dartotsu (MyAnimeList compatible)\n Version 1.1.0\n',
  );
  builder.element(
    'myanimelist',
    nest: () {
      builder.element(
        'myinfo',
        nest: () {
          builder.element('user_id', nest: service.auth?.user.value?.id ?? '0');
          builder.element(
            'user_name',
            nest: service.auth?.user.value?.name ?? '',
          );
          builder.element('user_export_type', nest: isAnime ? '1' : '2');
          builder.element(
            isAnime ? 'user_total_anime' : 'user_total_manga',
            nest: '${entries.length}',
          );
          builder.element(
            isAnime ? 'user_total_watching' : 'user_total_reading',
            nest: total('CURRENT'),
          );
          builder.element('user_total_completed', nest: total('COMPLETED'));
          builder.element('user_total_onhold', nest: total('PAUSED'));
          builder.element('user_total_dropped', nest: total('DROPPED'));
          builder.element(
            isAnime ? 'user_total_plantowatch' : 'user_total_plantoread',
            nest: total('PLANNING'),
          );
        },
      );
      for (final m in entries) {
        final malId = malIds[m.id];
        if (malId == null) {
          builder.comment(
            ' No MAL ID for ${service.id}:${m.id} (${m.shareLink}) ',
          );
        }
        final repeating = m.userStatus == 'REPEATING' ? '1' : '0';
        builder.element(
          isAnime ? 'anime' : 'manga',
          nest: () {
            builder.element(
              isAnime ? 'series_animedb_id' : 'manga_mangadb_id',
              nest: '${malId ?? 0}',
            );
            builder.element(
              isAnime ? 'series_title' : 'manga_title',
              nest: () => builder.cdata(m.mainName),
            );
            if (isAnime) {
              builder.element('series_type', nest: _malAnimeType(m.format));
              builder.element('series_episodes', nest: '${m.totalUnits ?? 0}');
            } else {
              builder.element('manga_volumes', nest: '${m.totalVolumes ?? 0}');
              builder.element('manga_chapters', nest: '${m.totalUnits ?? 0}');
            }
            builder.element('my_id', nest: '${m.userListId ?? 0}');
            if (isAnime) {
              builder.element(
                'my_watched_episodes',
                nest: '${m.userProgress ?? 0}',
              );
            } else {
              builder.element('my_read_volumes', nest: '${m.userVolume ?? 0}');
              builder.element(
                'my_read_chapters',
                nest: '${m.userProgress ?? 0}',
              );
            }
            builder.element('my_start_date', nest: _fmtDate(m.userStartedAt));
            builder.element(
              'my_finish_date',
              nest: _fmtDate(m.userCompletedAt),
            );
            builder.element(
              isAnime ? 'my_rated' : 'my_scanalation_group',
              nest: '',
            );
            builder.element(
              'my_score',
              nest: '${((m.userScore ?? 0) / 10).round()}',
            );
            builder.element('my_storage', nest: '');
            builder.element('my_storage_value', nest: '0.00');
            builder.element(
              'my_status',
              nest: _malStatus(m.userStatus, isAnime),
            );
            builder.element(
              'my_comments',
              nest: () => builder.cdata(m.notes ?? ''),
            );
            builder.element(
              isAnime ? 'my_times_watched' : 'my_times_read',
              nest: '${m.userRepeat}',
            );
            builder.element(
              isAnime ? 'my_rewatch_value' : 'my_reread_value',
              nest: '',
            );
            builder.element('my_priority', nest: 'LOW');
            builder.element('my_tags', nest: () => builder.cdata(''));
            builder.element(
              isAnime ? 'my_rewatching' : 'my_rereading',
              nest: repeating,
            );
            builder.element(
              isAnime ? 'my_rewatching_ep' : 'my_rereading_chap',
              nest: '0',
            );
            builder.element('my_discuss', nest: '1');
            builder.element('my_sns', nest: 'default');
            builder.element('update_on_import', nest: '1');
          },
        );
      }
    },
  );
  return builder.buildDocument().toXmlString(pretty: true);
}

String _malAnimeType(String? format) => switch ((format ?? '').toUpperCase()) {
  'TV' || 'TV_SHORT' => 'TV',
  'MOVIE' => 'Movie',
  'OVA' => 'OVA',
  'ONA' => 'ONA',
  'SPECIAL' => 'Special',
  'MUSIC' => 'Music',
  _ => 'Unknown',
};

String _fmtDate(Date? d) {
  if (d?.year == null) return '0000-00-00';
  final y = d!.year!.toString().padLeft(4, '0');
  final m = (d.month ?? 0).toString().padLeft(2, '0');
  final day = (d.day ?? 0).toString().padLeft(2, '0');
  return '$y-$m-$day';
}

String _malStatus(String? status, bool isAnime) => switch (status) {
  'CURRENT' || 'REPEATING' => isAnime ? 'Watching' : 'Reading',
  'COMPLETED' => 'Completed',
  'PAUSED' => 'On-Hold',
  'DROPPED' => 'Dropped',
  _ => isAnime ? 'Plan to Watch' : 'Plan to Read',
};
