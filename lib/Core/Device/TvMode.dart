import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../Preferences/PrefManager.dart';
import 'TvModePref.dart';

export 'TvModePref.dart';
export 'TvRules.dart';

const _channel = MethodChannel('dartotsu/device');

bool _deviceIsTv = false;
bool? _resolved;

/// What the device reported at launch, whatever the setting says.
bool get deviceIsTv => _deviceIsTv;

/// Whether the app runs in TV mode. Until [resolveTvModeSetting] has run
/// (the preferences are not open yet) this follows the device; after that it
/// follows the setting, so a change of the setting applies on the next start.
bool get isTvMode =>
    effectiveTvMode(resolved: _resolved, deviceIsTv: _deviceIsTv);

/// Asks the device whether it is a TV. Needs no preferences: call it before
/// `PrefManager.init()`, whose storage lookup already depends on the answer.
Future<void> detectTvDevice() async {
  _deviceIsTv = await _queryDevice();
}

/// Applies the TV mode setting to the device answer. Call once, after
/// `PrefManager.init()` and before the first frame.
void resolveTvModeSetting() {
  _resolved = resolveTvMode(PrefName.tvMode.value, deviceIsTv: _deviceIsTv);
}

/// Forces TV mode on or off in a test; null goes back to the device answer.
@visibleForTesting
void debugSetTvMode(bool? value) => _resolved = value;

/// Sets the device answer in a test.
@visibleForTesting
void debugSetDeviceIsTv(bool value) => _deviceIsTv = value;

Future<bool> _queryDevice() async {
  if (!Platform.isAndroid) return false;
  try {
    return await _channel.invokeMethod<bool>('isTv') ?? false;
  } catch (_) {
    return false;
  }
}
