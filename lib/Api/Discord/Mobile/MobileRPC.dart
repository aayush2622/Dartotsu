import 'dart:async';

import '../../../Core/NetworkManager/NetworkManager.dart';
import '../../../Core/Preferences/PrefManager.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../../Utils/Functions/SnackBar.dart';
import '../BaseDiscordRPC.dart';
import '../DiscordActivity.dart';
import '../DiscordPresence.dart';
import 'TokenManager.dart';
import '../../../Core/State/State.dart';
import '../../../Logger.dart';

class MobileRPC extends AppController implements BaseDiscordRPC {
  static const _sessionKey = 'DiscordHeadlessSession';

  final NetworkManager network = find();
  final MobileTokenManager tokenManager = MobileTokenManager();
  String? _sessionToken;
  String? _warnedToken;
  Future<void> _queue = Future.value();

  Map<String, dynamic> _payload(DiscordPresence p) => {
    'activities': [
      discordActivityJson(
        p,
        applicationId: MobileTokenManager.applicationId,
        platform: discordPlatform,
        largeImage: p.largeImage,
        smallImage: p.smallImage,
      ),
    ],
    if (_sessionToken != null) 'token': _sessionToken,
  };

  Future<T> _serial<T>(Future<T> Function() job) {
    final run = _queue.then((_) => job());
    _queue = run.then((_) {}, onError: (_) {});
    return run;
  }

  @override
  Future<bool> show(DiscordPresence presence) => _serial(() => _show(presence));

  Future<bool> _show(DiscordPresence presence, {bool retry = true}) async {
    if (!tokenManager.hasAuthToken) {
      discordLog('show skipped: no Discord token saved');
      return true;
    }
    final payload = _payload(presence);
    discordLog(
      'show: retry=$retry session=${_sessionToken != null} '
      'activities=${discordSafe(payload['activities'])}',
    );
    try {
      final token = await tokenManager.getToken();
      discordLog('show: POST users/@me/headless-sessions');
      final res = await network.post(
        'https://discord.com/api/v10/users/@me/headless-sessions',
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        data: payload,
      );
      discordLog('show: HTTP ${res.statusCode} body=${discordSafe(res.data)}');
      if (res.statusCode != 200) {
        throw NetworkException(
          statusCode: res.statusCode,
          message: res.statusMessage,
          data: res.data,
        );
      }
      _remember(res.data['token'] as String?);
      discordLog(
        'show: presence set, session present=${_sessionToken != null}',
      );
      return true;
    } on DiscordTokenRejected {
      final saved = tokenManager.authToken;
      if (_warnedToken != saved) {
        _warnedToken = saved;
        snackString('${getString.discordToken}: ${getString.invalidToken}');
      }
      logger('Discord token rejected', logLevel: LogLevel.error);
      return true;
    } on NetworkException catch (e) {
      discordLog(
        'show: network error HTTP ${e.statusCode} ${e.message} '
        'body=${discordSafe(e.data)}',
        level: LogLevel.error,
      );
      if (e.statusCode == 401 && retry) {
        discordLog('show: 401 from Discord, refreshing the access token');
        await tokenManager.clear();
        return _show(presence, retry: false);
      }
      logger(
        'Discord RPC show failed: ${e.statusCode}',
        logLevel: LogLevel.error,
      );
    } catch (e, st) {
      discordLog('show failed: $e\n$st', level: LogLevel.error);
      logger('Discord RPC show failed: $e', logLevel: LogLevel.error);
    }
    return false;
  }

  Future<void> sweep() async {
    final saved = loadCustomData<String>(
      _sessionKey,
      location: PrefLocation.PROTECTED,
    );
    if (saved == null || saved.isEmpty || _sessionToken != null) return;
    _sessionToken = saved;
    await clear();
  }

  void _remember(String? token) {
    _sessionToken = token;
    if (token == null || token.isEmpty) {
      removeCustomData(_sessionKey, location: PrefLocation.PROTECTED);
      return;
    }
    saveCustomData<String>(
      _sessionKey,
      token,
      location: PrefLocation.PROTECTED,
    );
  }

  @override
  Future<bool> clear() => _serial(_clear);

  Future<bool> _clear({bool retry = true}) async {
    final session = _sessionToken;
    if (session == null || !tokenManager.hasAuthToken) {
      discordLog(
        'clear skipped: session=${session != null} '
        'token saved=${tokenManager.hasAuthToken}',
      );
      return true;
    }
    try {
      final token = await tokenManager.getToken();
      discordLog('clear: POST users/@me/headless-sessions/delete');
      final res = await network.post(
        'https://discord.com/api/v10/users/@me/headless-sessions/delete',
        headers: {'Authorization': 'Bearer $token'},
        data: {'token': session},
      );
      discordLog('clear: HTTP ${res.statusCode} body=${discordSafe(res.data)}');
      if (res.statusCode == 401 && retry) {
        await tokenManager.clear();
        return await _clear(retry: false);
      }
      final gone = discordSessionGone(res.statusCode);
      if (gone) _remember(null);
      return gone;
    } on DiscordTokenRejected {
      return true;
    } catch (e) {
      discordLog('clear failed: $e', level: LogLevel.error);
      logger('Discord RPC clear failed: $e', logLevel: LogLevel.error);
      return false;
    }
  }

  Future<void> logout() async {
    discordLog('logout');
    await clear();
    await tokenManager.clear();
    tokenManager.removeAuthToken();
  }

  @override
  void onClose() {
    clear();
    super.onClose();
  }
}
