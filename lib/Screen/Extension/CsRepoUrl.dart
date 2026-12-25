import '../../Core/NetworkManager/NetworkManager.dart';
import '../../Core/State/State.dart';

/// Resolves CloudStream repository shortcodes (`megarepo` via `cutt.ly`,
/// `!code` via `py.md`) into repository URLs.
class CsRepoUrl {
  CsRepoUrl._();

  static final _shortcode = RegExp(r'^!?[A-Za-z0-9_-]+$');

  static Uri? shortenerUri(String input) {
    final code = input.trim();
    if (!_shortcode.hasMatch(code)) return null;
    return code.startsWith('!')
        ? Uri.https('py.md', '/${code.substring(1)}')
        : Uri.https('cutt.ly', '/$code');
  }

  /// Anything that is not a shortcode comes back trimmed; null when a
  /// shortcode leads nowhere.
  static Future<String?> resolve(String input) async {
    final start = shortenerUri(input);
    if (start == null) return input.trim();
    var current = start;
    for (var hop = 0; hop < 5; hop++) {
      final next = await find<NetworkManager>().redirectTarget(
        current.toString(),
      );
      if (next == null) break;
      current = current.resolve(next);
      if (current.host != start.host) return current.toString();
    }
    return null;
  }
}
