import 'package:dartotsu_extension_bridge/downloads.dart';
import 'package:dartotsu_extension_bridge/toolkit.dart';

/// Size of a plain video file, null for playlists and hosts that don't say.
Future<int?> directStreamSize(String url, Map<String, String>? headers) async {
  final path = Uri.tryParse(url)?.path.toLowerCase() ?? '';
  if (!url.startsWith('http') ||
      path.endsWith('.m3u8') ||
      path.endsWith('.mpd') ||
      path.endsWith('.torrent')) {
    return null;
  }
  try {
    final res = await openStream(
      url,
      headers: {...?headers, 'Range': 'bytes=0-0'},
    ).timeout(const Duration(seconds: 6));
    await res.drop();
    final type = res.headers['content-type']?.toLowerCase() ?? '';
    if (res.statusCode >= 400 ||
        type.contains('mpegurl') ||
        type.contains('dash+xml') ||
        type.startsWith('text/')) {
      return null;
    }
    final size = int.tryParse(
      res.statusCode == 206
          ? res.headers['content-range']?.split('/').last ?? ''
          : res.headers['content-length'] ?? '',
    );
    return size != null && size > 1024 * 1024 ? size : null;
  } catch (_) {
    return null;
  }
}

/// Seconds of video in one rendition; every rendition of a master is the same
/// length, so one playlist is enough to estimate all of them.
Future<double?> hlsDuration(
  HlsVariant variant,
  Map<String, String>? headers,
) async {
  try {
    final text = await fetchText(
      '${variant.uri}',
      headers: headers,
    ).timeout(const Duration(seconds: 6));
    final duration = parseMedia(text, variant.uri).duration;
    return duration > 0 ? duration : null;
  } catch (_) {
    return null;
  }
}
