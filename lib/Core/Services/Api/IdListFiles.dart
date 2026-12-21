import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

import '../../../Screen/Settings/Sync/Data/SyncIdIndex.dart';

/// The saved files of one id list. A new list is built next to them under
/// names of its own and only renamed into place once it is complete, so an
/// interrupted or late build never damages the list in use.
class IdListFiles {
  final bool anime;
  final File index;
  final File slugs;

  IdListFiles(String dir, {required this.anime})
    : index = File(
        p.join(dir, anime ? 'anime-ids-2.json' : 'manga-ids-3.json'),
      ),
      slugs = File(
        p.join(dir, anime ? 'anime-slugs.json' : 'manga-slugs.json'),
      );

  static final _running = <String>{};
  static int _count = 0;

  /// Removes what an earlier, killed run left behind.
  Future<void> sweep() async {
    try {
      await for (final file in index.parent.list()) {
        final name = p.basename(file.path);
        if (file is! File || !name.endsWith('.part')) continue;
        if (!name.startsWith('${p.basename(index.path)}.') &&
            !name.startsWith('${p.basename(slugs.path)}.')) {
          continue;
        }
        if (_running.any(name.contains)) continue;
        await drop(file);
      }
    } catch (_) {}
  }

  static Future<void> drop(File file) async {
    try {
      if (await file.exists()) await file.delete();
    } catch (_) {}
  }

  /// Saves [body], builds the index and the slug table from it and puts them
  /// in place, the index last. Returns the flat index.
  Future<List<int>> install(
    Stream<List<int>> body, {
    Duration parseLimit = const Duration(minutes: 5),
  }) async {
    final attempt = '$pid-${DateTime.now().microsecondsSinceEpoch}-${_count++}';
    final raw = File('${index.path}.$attempt.raw.part');
    final newIndex = File('${index.path}.$attempt.part');
    final newSlugs = File('${slugs.path}.$attempt.part');
    Future<void> clean() async {
      for (final file in [raw, newIndex, newSlugs]) {
        await drop(file);
      }
      _running.remove(attempt);
    }

    _running.add(attempt);
    Future<List<int>>? build;
    var built = false;
    try {
      await saveIdList(body, raw.path);
      build = compute(buildIdListFiles, (
        path: raw.path,
        index: newIndex.path,
        slugs: newSlugs.path,
        anime: anime,
      )).whenComplete(() => built = true);
      final flat = await build.timeout(parseLimit);
      await newSlugs.rename(slugs.path);
      await newIndex.rename(index.path);
      return flat;
    } finally {
      if (build == null || built) {
        await clean();
      } else {
        // Past the limit the isolate still writes: clean up after it.
        unawaited(build.then((_) => clean(), onError: (_) => clean()));
      }
    }
  }
}
