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
  bool get tooComplex => message.contains('query complexity');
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

/// Keeps request starts under AniList's limits: no more than [burst] in any
/// [burstWindow], and no more than [perMinute] in any minute. The API is
/// limited to 30 a minute while degraded and also refuses short bursts.
class RequestPacer {
  static const burst = 8;
  static const burstWindow = Duration(seconds: 5);
  static const perMinute = 28;
  static const _minute = Duration(minutes: 1);

  final _starts = <DateTime>[];

  /// Books the next free start and returns how long to wait for it.
  Duration book(DateTime now) {
    _starts.removeWhere((t) => now.difference(t) >= _minute);
    var at = now;
    for (final (limit, window) in const [
      (burst, burstWindow),
      (perMinute, _minute),
    ]) {
      if (_starts.length < limit) continue;
      final free = _starts[_starts.length - limit].add(window);
      if (free.isAfter(at)) at = free;
    }
    _starts.add(at);
    return at.difference(now);
  }
}

class AnilistClient {
  static const _endpoint = 'https://graphql.anilist.co/';

  final String Function() _tokenProvider;
  int _rateLimitResetEpoch = 0;
  final _pacer = RequestPacer();

  AnilistClient(this._tokenProvider);

  NetworkManager get _network => find();

  static const _slots = 6;
  static const _maxWait = 70;
  int _active = 0;
  final _queue = Queue<Completer<void>>();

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

  /// How long AniList is still refusing requests.
  Duration get blockedFor {
    final left =
        _rateLimitResetEpoch - DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return left > 0 ? Duration(seconds: left) : Duration.zero;
  }

  Future<void> _waitForWindow() async {
    final left =
        _rateLimitResetEpoch - DateTime.now().millisecondsSinceEpoch ~/ 1000;
    if (left <= 0) return;
    if (left > _maxWait) {
      throw AnilistException('Rate limited, wait ${left}s');
    }
    await Future<void>.delayed(Duration(seconds: left));
  }

  Map<String, String> _headers(bool useToken) {
    final token = _tokenProvider();
    return {
      'Content-Type': 'application/json; charset=UTF-8',
      'Accept': 'application/json',
      if (useToken && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  bool _handle429(NetworkResponse res, int nowSec) {
    if (res.statusCode != 429) return false;
    final retryAfter =
        int.tryParse(res.headers['retry-after']?.first ?? '') ?? 60;
    final reset = nowSec + retryAfter;
    // Once per wait, however many requests run into it.
    if (_rateLimitResetEpoch <= nowSec) {
      snackString(getString.anilistRateLimited('$retryAfter'));
    }
    if (reset > _rateLimitResetEpoch) _rateLimitResetEpoch = reset;
    return true;
  }

  /// Raw response body — no decode. [query] decodes it on the caller's
  /// thread; the large list queries decode + parse inside an isolate via
  /// [anilistData].
  Future<String> _send(
    String gql,
    Map<String, dynamic> variables,
    bool useToken,
  ) async {
    await _acquire();
    try {
      for (var attempt = 0; ; attempt++) {
        await _waitForWindow();
        final wait = _pacer.book(DateTime.now());
        if (wait > Duration.zero) await Future<void>.delayed(wait);
        final nowSec = DateTime.now().millisecondsSinceEpoch ~/ 1000;
        final res = await _network.post(
          _endpoint,
          headers: _headers(useToken),
          data: {'query': gql.trim(), 'variables': variables},
          decodeJson: false,
        );
        if (!_handle429(res, nowSec)) return res.data as String;
        if (attempt >= 2) {
          throw AnilistException('Rate limited, try again shortly');
        }
      }
    } finally {
      _release();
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
