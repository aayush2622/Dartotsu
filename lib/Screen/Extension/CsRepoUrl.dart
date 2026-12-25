import 'dart:convert';
import 'dart:io';

/// Resolves CloudStream repository shortcodes (e.g. `megarepo` via `cutt.ly`,
/// `!code` via `py.md`) into full repository URLs, with a DNS-over-HTTPS
/// fallback when the shortener domain is blocked by local DNS.
class CsRepoUrl {
  CsRepoUrl._();

  static final _fullUrl = RegExp(r'^https?://', caseSensitive: false);
  static final _shortcode = RegExp(r'^!?[A-Za-z0-9._-]+$');

  static bool isShortcode(String input) {
    final trimmed = input.trim();
    return trimmed.isNotEmpty &&
        !_fullUrl.hasMatch(trimmed) &&
        _shortcode.hasMatch(trimmed);
  }

  /// Builds the initial shortener URL for a shortcode, or null if invalid.
  static Uri? shortenerUri(String input) {
    final trimmed = input.trim();
    if (!isShortcode(trimmed)) return null;
    if (trimmed.startsWith('!')) {
      final code = trimmed.substring(1);
      if (code.isEmpty) return null;
      return Uri.https('py.md', '/$code');
    }
    return Uri.https('cutt.ly', '/$trimmed');
  }

  /// Resolves [raw] to a final repository URL. Full URLs are returned trimmed.
  /// Throws [FormatException] when a shortcode cannot be resolved.
  static Future<String> resolve(
    String raw, {
    Duration timeout = const Duration(seconds: 10),
  }) async {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      throw const FormatException('Repository URL or shortcode is empty');
    }
    if (_fullUrl.hasMatch(trimmed)) return trimmed;

    final start = shortenerUri(trimmed);
    if (start == null) {
      throw FormatException('Invalid repository shortcode: $trimmed');
    }

    var current = start;
    for (var hop = 0; hop < 5; hop++) {
      final next = await _fetchRedirect(current, timeout: timeout);
      if (next == null) {
        if (current == start) {
          throw FormatException('Could not resolve shortcode "$trimmed"');
        }
        return current.toString();
      }
      final resolved = current.resolve(next);
      if (resolved.host != start.host) {
        return resolved.toString();
      }
      current = resolved;
    }
    return current.toString();
  }

  static Future<String?> _fetchRedirect(
    Uri uri, {
    required Duration timeout,
  }) async {
    try {
      return await _headOrGetLocation(uri, timeout: timeout);
    } on SocketException {
      final ip = await _resolveDoh(uri.host, timeout: timeout);
      if (ip == null) rethrow;
      return _headOrGetLocation(
        uri,
        timeout: timeout,
        overrideIp: ip,
      );
    }
  }

  static Future<String?> _headOrGetLocation(
    Uri uri, {
    required Duration timeout,
    String? overrideIp,
  }) async {
    final client = HttpClient()..connectionTimeout = timeout;
    try {
      final target = overrideIp == null
          ? uri
          : uri.replace(host: overrideIp);
      final req = await client.getUrl(target).timeout(timeout);
      req.followRedirects = false;
      req.headers.set(HttpHeaders.hostHeader, uri.host);
      req.headers.set(
        HttpHeaders.userAgentHeader,
        'Mozilla/5.0 (compatible; Dartotsu)',
      );
      final res = await req.close().timeout(timeout);
      await res.drain<void>();
      if (res.statusCode >= 300 && res.statusCode < 400) {
        return res.headers.value(HttpHeaders.locationHeader);
      }
      return null;
    } finally {
      client.close(force: true);
    }
  }

  static Future<String?> _resolveDoh(
    String host, {
    required Duration timeout,
  }) async {
    const endpoints = [
      'https://cloudflare-dns.com/dns-query',
      'https://dns.google/resolve',
    ];
    for (final base in endpoints) {
      final client = HttpClient()..connectionTimeout = timeout;
      try {
        final uri = Uri.parse('$base?name=${Uri.encodeQueryComponent(host)}&type=A');
        final req = await client.getUrl(uri).timeout(timeout);
        req.headers.set(HttpHeaders.acceptHeader, 'application/dns-json');
        final res = await req.close().timeout(timeout);
        final body = await utf8.decoder.bind(res).join().timeout(timeout);
        final json = jsonDecode(body);
        if (json is! Map<String, dynamic>) continue;
        final answers = json['Answer'];
        if (answers is! List) continue;
        for (final entry in answers) {
          if (entry is Map<String, dynamic> && entry['type'] == 1) {
            final ip = entry['data'] as String?;
            if (ip != null && ip.isNotEmpty) return ip;
          }
        }
      } catch (_) {
        // try next DoH resolver
      } finally {
        client.close(force: true);
      }
    }
    return null;
  }
}
