import 'package:dartotsu_extension_bridge/dartotsu_extension_bridge.dart';
import 'package:dartotsu_extension_bridge/toolkit.dart';

import '../../../../Core/State/State.dart';

/// Parsed audio availability for a single episode (Sub / Dub).
class SubDubInfo {
  final bool hasSub;
  final bool hasDub;

  const SubDubInfo({this.hasSub = false, this.hasDub = false});

  bool get hasAny => hasSub || hasDub;
}

/// Counts of episodes with Sub / Dub audio across a loaded episode list.
class SubDubCounts {
  final int sub;
  final int dub;

  const SubDubCounts({this.sub = 0, this.dub = 0});

  bool get hasAny => sub > 0 || dub > 0;

  @override
  bool operator ==(Object other) =>
      other is SubDubCounts && other.sub == sub && other.dub == dub;

  @override
  int get hashCode => Object.hash(sub, dub);
}

/// Counts distinct episodes, so one listed by several groups counts once.
SubDubCounts countSubDub(Iterable<DEpisode> episodes) {
  final sub = <String>{};
  final dub = <String>{};
  for (final e in episodes) {
    final info = parseSubDub(scanlator: e.scanlator, title: e.name);
    if (!info.hasAny) continue;
    final key = '${seasonOf(e)}/${e.episodeNumber}';
    if (info.hasSub) sub.add(key);
    if (info.hasDub) dub.add(key);
  }
  return SubDubCounts(sub: sub.length, dub: dub.length);
}

final _subRegex = RegExp(r'\bsub(?:bed|s)?\b', caseSensitive: false);
final _dubRegex = RegExp(r'\bdub(?:bed|s)?\b', caseSensitive: false);
final _dualAudioRegex = RegExp(
  r'\bdual[\s\-_]*audio\b|\bmulti[\s\-_]*audio\b',
  caseSensitive: false,
);
final _titleAudioTagRegex = RegExp(
  r'[\[(]\s*(sub(?:bed)?|dub(?:bed)?|sub\s*[&/,+]\s*dub|dual[\s\-]*audio)\s*[\])]',
  caseSensitive: false,
);

/// Extracts Sub/Dub flags from Aniyomi-style extension episode metadata
/// (`scanlator` and optional bracketed audio tags in `title`).
SubDubInfo parseSubDub({String? scanlator, String? title}) {
  var hasSub = false;
  var hasDub = false;

  void inspect(String? text) {
    if (text == null || text.trim().isEmpty) return;
    if (_dualAudioRegex.hasMatch(text)) {
      hasSub = true;
      hasDub = true;
      return;
    }
    if (_subRegex.hasMatch(text)) hasSub = true;
    if (_dubRegex.hasMatch(text)) hasDub = true;
  }

  inspect(scanlator);

  if (!hasSub && !hasDub && title != null && title.trim().isNotEmpty) {
    for (final match in _titleAudioTagRegex.allMatches(title)) {
      inspect(match.group(0));
    }
  }

  return SubDubInfo(hasSub: hasSub, hasDub: hasDub);
}

/// Shared reactive registry so the Info tab can display Sub/Dub totals
/// once extension episodes finish loading in [WatchState].
class SubDubStore {
  SubDubStore._();

  static final _counts = <String, SubDubCounts>{}.liveMap;

  static String _key(String serviceId, String mediaId) => '$serviceId/$mediaId';

  static void set(String serviceId, String mediaId, SubDubCounts counts) {
    final k = _key(serviceId, mediaId);
    if (_counts[k] == counts) return;
    if (!counts.hasAny) {
      _counts.remove(k);
    } else {
      _counts[k] = counts;
    }
  }

  static SubDubCounts? of(String serviceId, String mediaId) =>
      _counts[_key(serviceId, mediaId)];
}
