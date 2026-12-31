import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:window_manager/window_manager.dart';

import '../../Core/Preferences/Incognito.dart';
import '../../Core/Preferences/PrefManager.dart';
import '../../Utils/Functions/AppWindow.dart';
import '../../Core/Desktop/TrayController.dart';
import '../../Screen/Player/Engine/Pip.dart';
import '../../Screen/Player/Engine/PipWindow.dart';
import 'BaseDiscordRPC.dart';
import 'DiscordPresence.dart';
import 'DiscordRpcRouter.dart';
import '../../Core/State/State.dart';
import '../../Logger.dart';

class _Entry {
  DiscordPresence presence;
  Duration shift = Duration.zero;

  _Entry(this.presence);
}

class DiscordPresenceController extends AppController
    with WidgetsBindingObserver {
  final _stack = <Object, _Entry>{};
  Timer? _debounce;
  Future<void> _queue = Future.value();
  DiscordPresence? _shown;
  bool _dirty = false;
  AppLifecycleState? _lifecycle;
  bool _held = false;
  DateTime? _pausedAt;
  bool _started = false;
  bool _exiting = false;
  ListenerId? _windowListener;
  final _watchers = <Disposer>[];

  BaseDiscordRPC get _rpc => find<BaseDiscordRPC>();

  bool get _hidden {
    if (_exiting || _lifecycle == AppLifecycleState.detached) return true;
    if (PipWindow.active) return false;
    if (findBuilt<TrayController>()?.concealed.value ?? false) return true;
    return switch (_lifecycle) {
      AppLifecycleState.paused || AppLifecycleState.hidden => true,
      AppLifecycleState.inactive =>
        Platform.isAndroid && !PlayerPip.active.value,
      _ => false,
    };
  }

  void start() {
    if (_started) return;
    _started = true;
    WidgetsBinding.instance.addObserver(this);
    if (Platform.isLinux || Platform.isWindows || Platform.isMacOS) {
      _windowListener = appWindow?.addListener(_onWindow);
    }
    final tray = tryFind<TrayController>();
    for (final Live live in [
      if (tray != null) tray.concealed,
      PlayerPip.active,
      PipWindow.controller,
    ]) {
      _watchers.add(onChange(live, (_) => _visibilityChanged()));
    }
    unawaited(find<DiscordRpcRouter>().sweep());
    for (final pref in <Live>[
      PrefName.discordRpc.rx,
      PrefName.discordBrowsing.rx,
      PrefName.incognito.rx,
      PrefName.discordImages.rx,
      PrefName.discordButtons.rx,
      PrefName.discordTimer.rx,
      PrefName.discordHideTitles.rx,
      PrefName.discordHideAdult.rx,
      PrefName.discordActivity.rx,
      PrefName.discordLive.rx,
      PrefName.discordNameMode.rx,
      PrefName.discordCustomName.rx,
      PrefName.discordStatusDisplay.rx,
      PrefName.discordDetailsTemplate.rx,
      PrefName.discordStateTemplate.rx,
      PrefName.discordLargeImage.rx,
      PrefName.discordSmallImage.rx,
      PrefName.discordTimerStyle.rx,
      PrefName.discordMediaButton.rx,
      PrefName.discordAppButton.rx,
      PrefName.discordButtonLabel.rx,
      PrefName.discordButtonUrl.rx,
      PrefName.discordPrivateText.rx,
      PrefName.discordShowWatching.rx,
      PrefName.discordShowReading.rx,
    ]) {
      onChange(pref, (_) => _schedule());
    }
    _schedule();
  }

  Object push(DiscordPresence presence) {
    final token = Object();
    _stack[token] = _Entry(presence);
    _schedule();
    return token;
  }

  void replace(Object token, DiscordPresence presence) {
    final entry = _stack[token];
    if (entry == null) return;
    entry.presence = presence;
    entry.shift = Duration.zero;
    _schedule();
  }

  void pop(Object token) {
    if (_stack.remove(token) != null) _schedule();
  }

  void hold() {
    if (_held) return;
    _held = true;
    _pausedAt ??= DateTime.now();
    _schedule();
  }

  void release() {
    if (!_held) return;
    _held = false;
    _settlePause();
    _schedule();
  }

  void _settlePause() {
    if (_held || _hidden) return;
    final since = _pausedAt;
    _pausedAt = null;
    if (since == null) return;
    final gap = DateTime.now().difference(since);
    for (final entry in _stack.values) {
      entry.shift += gap;
    }
  }

  Future<void> _enqueue(Future<void> Function() job) {
    final next = _queue.then((_) async {
      try {
        await job();
      } catch (e, st) {
        logError('DISCORD', e, st);
      }
    });
    _queue = next;
    return next;
  }

  Future<void> _shutdownPresence() async {
    _debounce?.cancel();
    await _queue.timeout(const Duration(seconds: 2), onTimeout: () {});
    try {
      await find<DiscordRpcRouter>().shutdown().timeout(
        const Duration(seconds: 3),
      );
    } catch (e, st) {
      logError('DISCORD', e, st);
    }
  }

  void _visibilityChanged() {
    if (_hidden) {
      _pausedAt ??= DateTime.now();
      _debounce?.cancel();
      unawaited(_enqueue(_sync));
    } else {
      _settlePause();
      _schedule();
    }
  }

  Future<void> _onWindow(WindowEvent event) async {
    if (event is! WindowCloseRequestedEvent || _exiting) return;
    if (findBuilt<TrayController>()?.willHide ?? false) return;
    _exiting = true;
    final request = event.request;
    final held = request.isCancelable && request.cancel();
    try {
      await _shutdownPresence();
    } finally {
      if (held) appWindow?.close();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final wasHidden = _hidden;
    _lifecycle = state;
    if (state == AppLifecycleState.detached) {
      _pausedAt ??= DateTime.now();
      unawaited(_shutdownPresence());
      return;
    }
    if (_hidden != wasHidden) _visibilityChanged();
  }

  DiscordPresence? get current {
    if (_stack.isEmpty) return null;
    final entry = _stack.values.last;
    return entry.presence.shifted(entry.shift);
  }

  DiscordPresence? _desired() {
    if (!PrefName.discordRpc.value || isIncognito) return null;
    if (_hidden || _held || _stack.isEmpty) return null;
    final style = PresenceStyle.fromPrefs();
    final shown = current;
    if (shown == null || !style.allows(shown)) return null;
    return shown.styled(style);
  }

  void resync() {
    _shown = null;
    _schedule();
  }

  void _schedule() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () {
      unawaited(_enqueue(_sync));
    });
  }

  void _retry() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 30), () {
      unawaited(_enqueue(_sync));
    });
  }

  Future<void> _sync() async {
    final want = _desired();
    try {
      if (want == null) {
        logger(
          'sync: nothing to show (enabled=${PrefName.discordRpc.value} '
          'incognito=$isIncognito hidden=$_hidden held=$_held '
          'entries=${_stack.length}) shown=${_shown != null} dirty=$_dirty',
          tag: 'DISCORD',
        );
        if (!_dirty) return;
        _shown = null;
        if (await _rpc.clear()) {
          _dirty = false;
        } else if (_desired() == null) {
          logger('sync: clear failed, retrying in 30s', tag: 'DISCORD');
          _retry();
        }
        return;
      }
      if (want == _shown) {
        logger('sync: presence unchanged, skipping', tag: 'DISCORD');
        return;
      }
      logger(
        'sync: showing ${want.name} | ${want.details} | ${want.state}',
        tag: 'DISCORD',
      );
      _dirty = true;
      _shown = want;
      if (!await _rpc.show(want)) {
        logger('sync: show failed, retrying in 30s', tag: 'DISCORD');
        _shown = null;
        _retry();
      }
    } catch (e) {
      logger('Discord presence sync failed: $e', logLevel: LogLevel.error);
      if (want == null) _retry();
    }
  }

  @override
  void onClose() {
    _debounce?.cancel();
    for (final watcher in _watchers) {
      watcher.dispose();
    }
    if (_started) {
      WidgetsBinding.instance.removeObserver(this);
      final listener = _windowListener;
      if (listener != null) appWindow?.removeListener(listener);
    }
    super.onClose();
  }
}
