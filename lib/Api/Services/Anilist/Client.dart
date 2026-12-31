import 'dart:async';
import 'dart:collection';
import 'dart:convert';

import '../../../Core/NetworkManager/NetworkManager.dart';
import '../../../Utils/Functions/SnackBar.dart';
import '../../../Core/State/State.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';

class AnilistException implements Exception {
  final String message;
  AnilistException(this.message);
  @override
  String toString() => message;
}

/// Decodes an AniList GraphQL response envelope and returns its `data` node.
/// Top-level so it can run inside a parse isolate.
Map<String, dynamic> anilistData(String body) {
  final map = jsonDecode(body) as Map<String, dynamic>;
  final errors = map['errors'];
  if (errors is List && errors.isNotEmpty) {
    throw AnilistException(
      (errors.first as Map)['message']?.toString() ?? 'Unknown error',
    );
  }
  final data = map['data'];
  if (data is! Map<String, dynamic>) {
    throw AnilistException('Malformed response');
  }
  return data;
}

class AnilistClient {
  static const _endpoint = 'https://graphql.anilist.co/';

  static const _windowSeconds = 60;
  static const _limit = 30;

  final String Function() _tokenProvider;

  NetworkManager get _network => find();

  /// Concurrency cap for in-flight AniList requests.
  static const _slots = 6;
  static const _maxWait = 70;
  int _active = 0;
  final _queue = Queue<Completer<void>>();

  /// Rate-limit tracking from `x-ratelimit-remaining` header.
  int _remaining = -1;
  int _windowStart = 0; // epoch seconds of current 60s window

  /// Pacing serialisation — one request at a time for reads.
  DateTime _lastStart = DateTime.fromMillisecondsSinceEpoch(0);
  Future<void> _paceTail = Future<void>.value();

  /// In-flight request dedup: query+variables -> Completer.
  final _inFlight = <String, Completer<String>>{};

  /// Memory cache: query+variables -> (body, fetchedAt).
  final _cache = <String, {String body, int fetchedAt}>();
  static const _cacheTtlSeconds = 120;

  Future<void> _acquire() async {
    if (_active < _slots) {
      _active++;
      return;
    }
    final turn = Completer<void>();
    _queue.add(turn);
    await turn.future;
  }

  void _release() {
    if (_queue.isNotEmpty) {
      _queue.removeFirst().complete();
    } else {
      _active--;
    }
  }

  Future<void> _pace() {
    final turn = _paceTail;
    final done = Completer<void>();
    _paceTail = done.future;
    return turn.then((_) async {
      try {
        final gap = _gap();
        if (gap > Duration.zero) await Future<void>.delayed(gap);
        _lastStart = DateTime.now();
      } finally {
        done.complete();
      }
    });
  }

  Duration _gap() {
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    if (_windowStart == 0) _windowStart = now;

    if (now - _windowStart >= _windowSeconds) {
      _windowStart = now;
      if (_remaining >= 0) _remaining = _limit;
    }

    final left = _windowStart + _windowSeconds - now;
    if (left <= 0) return Duration.zero;

    if (_remaining <= 0) {
      return Duration(seconds: left);
    }

    final timeLeft = _windowStart + _windowSeconds - now;
    final gapMs = (timeLeft * 1000) ~/ _remaining;
    return Duration(milliseconds: gapMs.clamp(100, timeLeft * 1000));
  }

  static String? _header(Map<String, List<String>> headers, String name) {
    for (final e in headers.entries) {
      if (e.key.toLowerCase() == name && e.value.isNotEmpty) {
        return e.value.first;
      }
    }
    return null;
  }

  void _noteRateLimit(NetworkResponse<dynamic> res) {
    final remaining = int.tryParse(
      _header(res.headers, 'x-ratelimit-remaining') ?? '',
    );
    if (remaining != null) _remaining = remaining;
  }

  bool _handle429(NetworkResponse res, int nowSec) {
    if (res.statusCode != 429) return false;
    final retryAfter =
        int.tryParse(res.headers['retry-after']?.first ?? '') ?? 60;
    final reset = nowSec + retryAfter;
    if (reset > (_windowStart + _windowSeconds)) {
      _windowStart = reset - _windowSeconds;
    }
    return true;
  }

  String _cacheKey(String gql, Map<String, dynamic> variables) =>
      '${gql.hashCode}|${variables.hashCode}';

  String? _cacheRead(String key) {
    final entry = _cache[key];
    if (entry == null) return null;
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    if (now - entry.fetchedAt > _cacheTtlSeconds) {
      _cache.remove(key);
      return null;
    }
    return entry.body;
  }

  void _cacheWrite(String key, String body) {
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    _cache[key] = (body: body, fetchedAt: now);
    if (_cache.length > 200) _cache.remove(_cache.keys.first);
  }

  Future<String> _send(
    String gql,
    Map<String, dynamic> variables,
    bool useToken,
  ) async {
    final write = gql.trimLeft().startsWith('mutation');
    final key = _cacheKey(gql, variables);

    if (!write) {
      final existing = _inFlight[key];
      if (existing != null) return existing.future;
    }

    if (!write) {
      final cached = _cacheRead(key);
      if (cached != null) return cached;
    }

    final completer = Completer<String>();
    if (!write) _inFlight[key] = completer;

    try {
      await _acquire();
      try {
        for (var attempt = 0; ; attempt++) {
          if (!write) await _pace();
          final nowSec = DateTime.now().millisecondsSinceEpoch ~/ 1000;
          final res = await _network.post(
            _endpoint,
            headers: _headers(useToken),
            data: {'query': gql.trim(), 'variables': variables},
            decodeJson: false,
          );
          _noteRateLimit(res);
          if (!_handle429(res, nowSec)) {
            final body = res.data as String;
            if (!write) _cacheWrite(key, body);
            return body;
          }
          if (attempt >= 2) {
            throw AnilistException('Rate limited, try again shortly');
          }
        }
      } finally {
        _release();
      }
    } finally {
      if (!write) _inFlight.remove(key);
      completer.complete();
    }
  }

  /// Decoded `data` node. Use for light queries and mutations.
  Future<Map<String, dynamic>> query(
    String gql, {
    Map<String, dynamic> variables = const {},
    bool useToken = true,
    bool showErrors = true,
  }) async {
    try {
      return anilistData(await _send(gql, variables, useToken));
    } on AnilistException {
      rethrow;
    } catch (e) {
      if (showErrors) {
        snackString(getString.serviceError(getString.anilist, e.toString()));
      }
      throw AnilistException(e.toString());
    }
  }

  /// Raw response body for the large list queries.
  Future<String> queryRaw(
    String gql, {
    Map<String, dynamic> variables = const {},
    bool useToken = true,
  }) => _send(gql, variables, useToken);
}
