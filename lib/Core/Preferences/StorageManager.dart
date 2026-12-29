import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import 'PrefManager.dart';
import '../../Logger.dart';

class StorageManager {
  /// Prompts for storage access, onboarding included. After these only the
  /// user's own grant turns it on.
  static const _maxAsks = 2;
  static Future<void>? _asking;
  static final _moving = <String, Future<void>>{};

  static String _withAppRoot(String base) =>
      base.endsWith('Dartotsu') ? base : path.join(base, 'Dartotsu');

  static Future<Directory?> getDirectory({
    String? subPath,
    bool useCustomPath = false,
    bool useSystemPath = true,
    bool ask = true,
  }) async {
    final appDir = await getApplicationDocumentsDirectory();

    try {
      final customPath = useCustomPath ? loadData(PrefName.customPath) : '';
      final isApple = Platform.isIOS || Platform.isMacOS;

      Future<Directory> ensureDir(String path) async {
        final dir = Directory(path.fixSeparator);
        if (!await dir.exists()) {
          await dir.create(recursive: true);
        }
        return dir;
      }

      if (isApple) {
        return await ensureDir(
          path.join(appDir.path, 'Dartotsu', subPath ?? ''),
        );
      }

      if (Platform.isAndroid) {
        final appBase = path.join(_withAppRoot(appDir.path), subPath ?? '');
        if (useSystemPath || !await _ensurePermission(ask: ask)) {
          return await ensureDir(appBase);
        }

        final emulatedRoot = await getEmulatedRoot();

        final basePath = customPath.isNotEmpty
            ? _withAppRoot(customPath)
            : _withAppRoot(emulatedRoot);

        final target = path.join(basePath, subPath ?? '');
        try {
          final dir = await ensureDir(target);
          final probe = File(path.join(dir.path, '.dartotsu_probe'));
          await probe.writeAsString('');
          await probe.delete();
          if (subPath != null && _isCarried(subPath)) {
            await (_moving[dir.path] ??= _moveMissing(Directory(appBase), dir));
          }
          return dir;
        } catch (e) {
          logger(
            'Storage path $target is not writable ($e), using app storage',
            logLevel: LogLevel.warning,
          );
          return await ensureDir(
            path.join(_withAppRoot(appDir.path), subPath ?? ''),
          );
        }
      }

      final base = customPath.isNotEmpty ? customPath : appDir.path;
      return await ensureDir(path.join(_withAppRoot(base), subPath ?? ''));
    } catch (e) {
      logger('Error getting directory: $e', logLevel: LogLevel.error);
      // Never the bare documents folder: callers empty or delete what they get.
      final dir = Directory(
        path.join(_withAppRoot(appDir.path), subPath ?? '').fixSeparator,
      );
      try {
        await dir.create(recursive: true);
      } catch (_) {}
      return dir;
    }
  }

  /// Installed extensions and mpv files are small and read from one folder, so
  /// they follow to the public one. Downloads stay and are read from both.
  static bool _isCarried(String subPath) =>
      subPath == 'mpv' || subPath.startsWith('bridge/');

  static Future<void> _moveMissing(Directory from, Directory to) async {
    if (path.equals(from.path, to.path) || !await from.exists()) return;
    try {
      await for (final entity in from.list(recursive: true)) {
        if (entity is! File) continue;
        final target = File(
          path.join(to.path, path.relative(entity.path, from: from.path)),
        );
        if (await target.exists()) continue;
        await target.parent.create(recursive: true);
        await entity.copy(target.path);
        await entity.delete();
      }
    } catch (e) {
      logger('Moving ${from.path} failed: $e', logLevel: LogLevel.warning);
    }
  }

  /// The app storage twin of [current], which was in use while storage access
  /// was missing. Null when there is none. Read it, never write to it.
  static Future<Directory?> fallbackDirectory(
    String subPath,
    Directory current,
  ) async {
    if (!Platform.isAndroid) return null;
    final appDir = await getApplicationDocumentsDirectory();
    final dir = Directory(path.join(_withAppRoot(appDir.path), subPath));
    if (path.equals(dir.path, current.path) || !await dir.exists()) return null;
    return dir;
  }

  static Future<bool> _ensurePermission({required bool ask}) async {
    if (await hasStoragePermission()) return true;
    if (!ask) return false;
    await (_asking ??= _askIfDue());
    return hasStoragePermission();
  }

  static Future<void> _askIfDue() async {
    if (!loadData(PrefName.hasCompletedOnboarding)) return;
    if (loadData(PrefName.storageAsks) >= _maxAsks) return;
    noteAsked();
    await requestPermission();
  }

  static void noteAsked() =>
      saveData(PrefName.storageAsks, loadData(PrefName.storageAsks) + 1);

  static Future<Directory?> getTmpDirectory() async {
    final defaultDirectory = await getDirectory();
    String dbDir = path.join(defaultDirectory!.path, 'tmp');
    await Directory(dbDir).create(recursive: true);
    return Directory(dbDir);
  }

  static Future<String> getEmulatedRoot() async {
    try {
      final dir = await getExternalStorageDirectory();
      final pathStr = dir?.path ?? '';

      final match = RegExp(r'/storage/emulated/(\d+)/').firstMatch(pathStr);

      return match != null
          ? '/storage/emulated/${match.group(1)}'
          : '/storage/emulated/0';
    } catch (e, st) {
      logError('StorageManager', e, st);
      return '/storage/emulated/0';
    }
  }

  static Future<bool> requestPermission() async {
    if (!Platform.isAndroid) return true;

    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    if (androidInfo.version.sdkInt <= 29) {
      final storagePermission = Permission.storage;
      if (await storagePermission.isGranted) return true;
      final storageStatus = await storagePermission.request();
      return storageStatus.isGranted;
    }

    final manageStoragePermission = Permission.manageExternalStorage;

    if (await manageStoragePermission.isGranted) return true;
    final manageStorageStatus = await manageStoragePermission.request();
    return manageStorageStatus.isGranted;
  }

  static Future<bool> hasStoragePermission() async {
    if (!Platform.isAndroid) return true;

    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    if (androidInfo.version.sdkInt <= 29) {
      final storagePermission = Permission.storage;
      return await storagePermission.isGranted;
    }

    final manageStoragePermission = Permission.manageExternalStorage;

    return await manageStoragePermission.isGranted;
  }
}

extension StringPathExtension on String {
  String get fixSeparator {
    if (Platform.isWindows) {
      return replaceAll("/", path.separator);
    } else {
      return replaceAll("\\", "/");
    }
  }
}
