import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:xml/xml.dart';

import '../../Api/Services/Anilist/Data/Media.dart';
import '../../Core/Services/MediaService.dart';
import '../../Core/Services/MediaServiceController.dart';
import '../../Core/Services/Model/Date.dart';
import '../../Core/Services/Model/Media.dart';
import '../../Core/State/State.dart';
import '../../Utils/Functions/SnackBar.dart';
import '../../Widgets/Components/ChoiceSheet.dart';

enum ListExportFormat { xml, json, tarGz }

Future<void> showExportListSheet(BuildContext context) async {
  final service = find<MediaServiceController>().currentService.value;
  final queries = service.getQueries;
  if (queries == null) {
    snackString('${service.name} does not support list export');
    return;
  }

  final format = await showChoiceSheet<ListExportFormat>(
    context,
    title: 'Export list (${service.name})',
    icon: Icons.file_download_outlined,
    selected: ListExportFormat.xml,
    options: const [
      ChoiceOption(ListExportFormat.xml, 'MAL XML (.xml)'),
      ChoiceOption(ListExportFormat.json, 'JSON (.json)'),
      ChoiceOption(ListExportFormat.tarGz, 'Archive (.tar.gz — XML + JSON)'),
    ],
  );
  if (format == null) return;

  try {
    snackString('Loading your ${service.name} list...');
    final anime = <Media>[];
    final manga = <Media>[];
    final seenAnime = <String>{};
    final seenManga = <String>{};

    if (service.hasVideo) {
      final map = await queries.getMediaLists(anime: true);
      for (final list in map.values) {
        for (final m in list) {
          if (seenAnime.add(m.id)) anime.add(m);
        }
      }
    }
    if (service.hasReading) {
      final map = await queries.getMediaLists(anime: false);
      for (final list in map.values) {
        for (final m in list) {
          if (seenManga.add(m.id)) manga.add(m);
        }
      }
    }

    if (anime.isEmpty && manga.isEmpty) {
      snackString('No list entries found to export');
      return;
    }

    final ext = switch (format) {
      ListExportFormat.xml => 'xml',
      ListExportFormat.json => 'json',
      ListExportFormat.tarGz => 'tar.gz',
    };
    final date = DateTime.now().toIso8601String().split('T').first;
    final fileName = 'dartotsu-${service.id}-$date.$ext';
    final bytes = _buildBytes(format, service, anime, manga);

    final path = await FilePicker.saveFile(
      dialogTitle: 'Export list',
      fileName: fileName,
      bytes: bytes,
    );
    if (path != null && path.isNotEmpty) {
      final file = File(path);
      if (!await file.exists()) {
        await file.writeAsBytes(bytes, flush: true);
      }
    }
    snackString('Exported ${anime.length + manga.length} entries as $fileName');
  } catch (e) {
    snackString('Export failed: $e');
  }
}

Uint8List _buildBytes(
  ListExportFormat format,
  MediaService service,
  List<Media> anime,
  List<Media> manga,
) {
  final jsonPayload = _buildJson(service, anime, manga);
  switch (format) {
    case ListExportFormat.json:
      return Uint8List.fromList(utf8.encode(jsonPayload));
    case ListExportFormat.xml:
      final xml = _buildMalXml(service, anime.isNotEmpty ? anime : manga, isAnime: anime.isNotEmpty);
      return Uint8List.fromList(utf8.encode(xml));
    case ListExportFormat.tarGz:
      final archive = Archive();
      void addText(String name, String text) {
        final data = utf8.encode(text);
        archive.addFile(ArchiveFile(name, data.length, data));
      }
      addText('list.json', jsonPayload);
      if (anime.isNotEmpty) {
        addText('anime.xml', _buildMalXml(service, anime, isAnime: true));
      }
      if (manga.isNotEmpty) {
        addText('manga.xml', _buildMalXml(service, manga, isAnime: false));
      }
      final tarBytes = TarEncoder().encode(archive);
      final gzBytes = GZipEncoder().encode(tarBytes);
      return Uint8List.fromList(gzBytes);
  }
}

String _buildJson(MediaService service, List<Media> anime, List<Media> manga) {
  final payload = {
    'service': service.id,
    'exportedAt': DateTime.now().toIso8601String(),
    'anime': [for (final m in anime) _entryMap(m)],
    'manga': [for (final m in manga) _entryMap(m)],
  };
  return const JsonEncoder.withIndent('  ').convert(payload);
}

Map<String, dynamic> _entryMap(Media m) => {
  'id': m.id,
  'malId': m is AnilistMedia ? m.idMal : m.malId,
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
  List<Media> entries, {
  required bool isAnime,
}) {
  int countStatus(bool Function(String? s) test) =>
      entries.where((m) => test(m.userStatus)).length;

  final totalCurrent = countStatus(
    (s) => s == 'CURRENT' || s == 'REPEATING',
  );
  final totalCompleted = countStatus((s) => s == 'COMPLETED');
  final totalPaused = countStatus((s) => s == 'PAUSED');
  final totalDropped = countStatus((s) => s == 'DROPPED');
  final totalPlanned = countStatus(
    (s) =>
        s == null ||
        s == 'PLANNING' ||
        (s != 'CURRENT' &&
            s != 'REPEATING' &&
            s != 'COMPLETED' &&
            s != 'PAUSED' &&
            s != 'DROPPED'),
  );

  final builder = XmlBuilder();
  builder.processing('xml', 'version="1.0" encoding="UTF-8"');
  builder.comment(
    '\n Created by XML Export feature at Dartotsu (MyAnimeList compatible)\n Version 1.1.0\n',
  );
  builder.element('myanimelist', nest: () {
    builder.element('myinfo', nest: () {
      builder.element('user_id', nest: service.auth?.user.value?.id ?? '0');
      builder.element('user_name', nest: service.auth?.user.value?.name ?? '');
      builder.element('user_export_type', nest: isAnime ? '1' : '2');
      builder.element(
        isAnime ? 'user_total_anime' : 'user_total_manga',
        nest: '${entries.length}',
      );
      builder.element(
        isAnime ? 'user_total_watching' : 'user_total_reading',
        nest: '$totalCurrent',
      );
      builder.element('user_total_completed', nest: '$totalCompleted');
      builder.element('user_total_onhold', nest: '$totalPaused');
      builder.element('user_total_dropped', nest: '$totalDropped');
      builder.element(
        isAnime ? 'user_total_plantowatch' : 'user_total_plantoread',
        nest: '$totalPlanned',
      );
    });
    final missing = <Media>[];
    for (final m in entries) {
      final malId = m is AnilistMedia
          ? m.idMal
          : (m.malId ?? int.tryParse(m.id));
      if (malId == null || malId <= 0) {
        missing.add(m);
        continue;
      }
      final repeating = m.userStatus == 'REPEATING' ? '1' : '0';
      builder.element(isAnime ? 'anime' : 'manga', nest: () {
        builder.element(
          isAnime ? 'series_animedb_id' : 'manga_mangadb_id',
          nest: '$malId',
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
          builder.element('my_watched_episodes', nest: '${m.userProgress ?? 0}');
        } else {
          builder.element('my_read_volumes', nest: '${m.userVolume ?? 0}');
          builder.element('my_read_chapters', nest: '${m.userProgress ?? 0}');
        }
        builder.element('my_start_date', nest: _fmtDate(m.userStartedAt));
        builder.element('my_finish_date', nest: _fmtDate(m.userCompletedAt));
        builder.element(isAnime ? 'my_rated' : 'my_scanalation_group', nest: '');
        builder.element('my_score', nest: '${((m.userScore ?? 0) / 10).round()}');
        builder.element('my_storage', nest: '');
        builder.element('my_storage_value', nest: '0.00');
        builder.element('my_status', nest: _malStatus(m.userStatus, isAnime));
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
      });
    }
    if (missing.isNotEmpty) {
      final notes = [
        for (final m in missing)
          'MAL entry not found for "${m.mainName}" ${m.shareLink}',
      ].join('\n        ');
      builder.comment('\n        $notes\n    ');
    }
  });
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
