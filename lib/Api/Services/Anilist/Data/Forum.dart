import 'dart:convert';

import '../../../../Core/Services/Model/Forum.dart';
import '../../../../Core/Services/Model/Social.dart';
import 'Social.dart';

const anilistForumReleaseCategoryId = 5;

const anilistForumCategories = <ForumCategory>[
  ForumCategory(7, 'General'),
  ForumCategory(1, 'Anime'),
  ForumCategory(2, 'Manga'),
  ForumCategory(
    anilistForumReleaseCategoryId,
    'Release Discussion',
    release: true,
  ),
  ForumCategory(13, 'Site Announcements', postable: false),
  ForumCategory(19, 'Events'),
  ForumCategory(8, 'News'),
  ForumCategory(9, 'Music'),
  ForumCategory(10, 'Gaming'),
  ForumCategory(4, 'Visual Novels'),
  ForumCategory(3, 'Light Novels'),
  ForumCategory(16, 'Forum Games'),
  ForumCategory(15, 'Recommendations'),
  ForumCategory(11, 'Site Feedback'),
  ForumCategory(12, 'Bug Reports'),
  ForumCategory(18, 'AniList Apps'),
];

UserBrief? mapForumUser(Object? node) {
  if (node is! Map) return null;
  final user = mapUserBrief(Map<String, dynamic>.from(node));
  if (user.name.isEmpty) return null;
  return user;
}

ForumThread? mapForumThread(Object? node) {
  if (node is! Map) return null;
  final json = Map<String, dynamic>.from(node);
  final id = json['id'];
  if (id == null) return null;
  final threadId = '$id';
  return ForumThread(
    id: threadId,
    title: (json['title'] as String? ?? '').trim(),
    body: json['body'] as String?,
    html: repairAnilistSpoilers(
      json['body'] as String?,
      json['html'] as String?,
    ),
    user: mapForumUser(json['user']),
    replyUser: mapForumUser(json['replyUser']),
    replyCount: (json['replyCount'] as num?)?.toInt() ?? 0,
    viewCount: (json['viewCount'] as num?)?.toInt() ?? 0,
    likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
    isLiked: json['isLiked'] == true,
    isLocked: json['isLocked'] == true,
    isSticky: json['isSticky'] == true,
    isSubscribed: json['isSubscribed'] == true,
    createdAt: (json['createdAt'] as num?)?.toInt() ?? 0,
    repliedAt: (json['repliedAt'] as num?)?.toInt() ?? 0,
    siteUrl:
        json['siteUrl'] as String? ??
        'https://anilist.co/forum/thread/$threadId',
    categories: [
      for (final c in (json['categories'] as List? ?? const [])) ?_category(c),
    ],
    media: [
      for (final m in (json['mediaCategories'] as List? ?? const []))
        ?_media(m),
    ],
  );
}

ForumCategory? _category(Object? node) {
  if (node is! Map || node['id'] == null) return null;
  return ForumCategory(
    (node['id'] as num).toInt(),
    node['name'] as String? ?? '',
  );
}

ForumMedia? _media(Object? node) {
  if (node is! Map) return null;
  final id = node['id'];
  if (id == null) return null;
  final title =
      (node['title'] as Map?)?['userPreferred'] as String? ??
      (node['title'] as Map?)?['romaji'] as String? ??
      '';
  return ForumMedia(id: '$id', title: title, anime: node['type'] != 'MANGA');
}

ForumPage mapForumPage(Object? node) {
  final page = node is Map ? node : const {};
  final threads = page['threads'] as List? ?? const [];
  return ForumPage([
    for (final t in threads) ?mapForumThread(t),
  ], hasNext: (page['pageInfo'] as Map?)?['hasNextPage'] == true);
}

ForumComment? mapForumComment(Object? node, String threadId) {
  if (node is! Map) return null;
  final json = Map<String, dynamic>.from(node);
  final id = json['id'];
  if (id == null) return null;
  final parent = json['threadId'];
  return ForumComment(
    id: '$id',
    threadId: parent == null ? threadId : '$parent',
    user: mapForumUser(json['user']),
    text: json['comment'] as String? ?? '',
    html: repairAnilistSpoilers(
      json['comment'] as String?,
      json['html'] as String? ?? _htmlOrNull(json['comment']),
    ),
    likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
    isLiked: json['isLiked'] == true,
    isLocked: json['isLocked'] == true,
    createdAt: (json['createdAt'] as num?)?.toInt() ?? 0,
    siteUrl: json['siteUrl'] as String?,
    children: _children(json['childComments'], threadId),
  );
}

List<ForumComment> _children(Object? raw, String threadId) {
  final decoded = raw is String ? _decode(raw) : raw;
  if (decoded is! List) return const [];
  return [for (final c in decoded) ?mapForumComment(c, threadId)];
}

String? _htmlOrNull(Object? raw) {
  if (raw is! String) return null;
  return RegExp(
        r'<\s*(p|div|h[1-6]|ul|ol|li|center|img|br|hr|blockquote|span|a)\b',
        caseSensitive: false,
      ).hasMatch(raw)
      ? raw
      : null;
}

final _mdSpoiler = RegExp(r'~!(.*?)!~', dotAll: true);
final _spoilerOpen = RegExp(
  '''<span[^>]*class=['"]markdown_spoiler['"][^>]*>\\s*<span>''',
  caseSensitive: false,
);
final _blockTag = RegExp(
  r'<(/?)(span|p|h[1-6]|hr|ul|ol|pre|div|center|blockquote)\b[^>]*>',
  caseSensitive: false,
);
const _escapedClose = '&lt;/span&gt;';

/// AniList's HTML converter closes a `~! ... !~` spoiler at the first block,
/// so a code fence inside one leaks out. Rebuild those from the markdown.
String? repairAnilistSpoilers(String? markdown, String? html) {
  if (markdown == null || !markdown.contains('~!')) return html;
  final spoilers = [
    for (final m in _mdSpoiler.allMatches(markdown)) m.group(1)!,
  ];
  if (spoilers.isEmpty) return html;
  if (html == null || !_hasRealSpoiler(html)) {
    return _documentFromMarkdown(markdown);
  }
  return _patchSpoilers(html, spoilers) ?? _documentFromMarkdown(markdown);
}

bool _hasRealSpoiler(String html) => _spoilerOpen.hasMatch(html);

String? _patchSpoilers(String html, List<String> spoilers) {
  var out = html;
  var from = 0;
  for (final spoiler in spoilers) {
    final open = _spoilerOpen.firstMatch(out.substring(from));
    if (open == null) return null;
    final start = from + open.start;
    final after = from + open.end;
    final intact = _intactClose(out, after);
    if (intact != null) {
      from = intact;
      continue;
    }
    final end = _brokenClose(out, after);
    if (end == null) return null;
    final block = _spoilerBlock(spoiler);
    out = out.replaceRange(start, end, block);
    from = start + block.length;
  }
  return out;
}

int? _intactClose(String html, int start) {
  var depth = 2;
  for (final m in _blockTag.allMatches(html, start)) {
    final close = m.group(1) == '/';
    final name = m.group(2)!.toLowerCase();
    if (name == 'span') {
      depth += close ? -1 : 1;
      if (depth == 0) return m.end;
    } else if (!close) {
      return null;
    }
  }
  return null;
}

int? _brokenClose(String html, int start) {
  final marker = html.toLowerCase().indexOf(_escapedClose, start);
  if (marker < 0) return null;
  var end = marker;
  for (var n = 0; n < 2; n++) {
    final i = html.toLowerCase().indexOf(_escapedClose, n == 0 ? start : end);
    if (i < 0) break;
    end = i + _escapedClose.length;
  }
  final pre = html.toLowerCase().lastIndexOf('<pre', end);
  final preEnd = html.toLowerCase().indexOf('</pre>', marker);
  if (pre >= start && preEnd > marker) return preEnd + '</pre>'.length;
  return end;
}

String _documentFromMarkdown(String markdown) {
  final out = StringBuffer();
  var cursor = 0;
  for (final m in _mdSpoiler.allMatches(markdown)) {
    out.write(_chunk(markdown.substring(cursor, m.start)));
    out.write(_spoilerBlock(m.group(1)!));
    cursor = m.end;
  }
  out.write(_chunk(markdown.substring(cursor)));
  return out.toString();
}

String _spoilerBlock(String inner) =>
    '<div rel="spoiler">${_renderBody(inner)}</div>';

String _renderBody(String raw) {
  final lines = _unwrapFence(raw).split(RegExp(r'\r?\n'));
  final out = StringBuffer();
  final block = RegExp(
    r'^</?(h[1-6]|hr|ul|ol|li|p|div|center|pre|blockquote|br)\b',
    caseSensitive: false,
  );
  for (final line in lines) {
    var trimmed = line.trim();
    if (trimmed == '```' || trimmed == '~~~') continue;
    if (trimmed.startsWith('```') &&
        trimmed.endsWith('```') &&
        trimmed.length > 6) {
      trimmed = trimmed.substring(3, trimmed.length - 3).trim();
    }
    final heading = RegExp(r'^(#{1,6})\s+(.*)$').firstMatch(trimmed);
    if (heading != null) {
      final level = heading.group(1)!.length;
      out.write('<h$level>${heading.group(2)}</h$level>');
      continue;
    }
    if (trimmed.isEmpty) {
      out.write('<br>');
      continue;
    }
    out.write(trimmed);
    if (!block.hasMatch(trimmed)) out.write('<br>');
  }
  return _chunk(out.toString());
}

String _unwrapFence(String inner) {
  var s = inner.trim();
  s = s.replaceFirst(RegExp(r'^```[^\n]*\r?\n?'), '');
  s = s.replaceFirst(RegExp(r'\r?\n?```\s*$'), '');
  s = s.replaceFirst(RegExp(r'^~~~[^\n]*\r?\n?'), '');
  s = s.replaceFirst(RegExp(r'\r?\n?~~~\s*$'), '');
  return s.trim();
}

String _chunk(String raw) {
  if (raw.trim().isEmpty) return '';
  return raw
      .replaceAllMapped(
        RegExp(r'~~~([\s\S]*?)~~~'),
        (m) => '<center>${m.group(1)}</center>',
      )
      .replaceAllMapped(
        RegExp(r'img(\d+)%?\(([^)\s]+)\)'),
        (m) => '<img width="${m.group(1)}" src="${m.group(2)}">',
      )
      .replaceAllMapped(
        RegExp(r'img\(([^)\s]+)\)'),
        (m) => '<img src="${m.group(1)}">',
      );
}

Object? _decode(String raw) {
  try {
    return jsonDecode(raw);
  } catch (_) {
    return null;
  }
}

ForumCommentPage mapForumComments(Object? node, String threadId) {
  final page = node is Map ? node : const {};
  final comments = page['threadComments'] as List? ?? const [];
  return ForumCommentPage([
    for (final c in comments) ?mapForumComment(c, threadId),
  ], hasNext: (page['pageInfo'] as Map?)?['hasNextPage'] == true);
}
