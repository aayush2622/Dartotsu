import 'Social.dart';

enum ForumFeed { overview, recent, newest, subscribed, search }

class ForumCategory {
  final int id;
  final String name;

  const ForumCategory(this.id, this.name);
}

class ForumMedia {
  final String id;
  final String title;
  final bool anime;

  const ForumMedia({
    required this.id,
    required this.title,
    required this.anime,
  });
}

class ForumThread {
  final String id;
  final String title;
  final String? body;
  final String? html;
  final UserBrief? user;
  final UserBrief? replyUser;
  final int replyCount;
  final int viewCount;
  int likeCount;
  bool isLiked;
  final bool isLocked;
  final bool isSticky;
  bool isSubscribed;
  final int createdAt;
  final int repliedAt;
  final String? siteUrl;
  final List<ForumCategory> categories;
  final List<ForumMedia> media;

  ForumThread({
    required this.id,
    required this.title,
    this.body,
    this.html,
    this.user,
    this.replyUser,
    this.replyCount = 0,
    this.viewCount = 0,
    this.likeCount = 0,
    this.isLiked = false,
    this.isLocked = false,
    this.isSticky = false,
    this.isSubscribed = false,
    this.createdAt = 0,
    this.repliedAt = 0,
    this.siteUrl,
    this.categories = const [],
    this.media = const [],
  });

  String get preview {
    final raw = body;
    if (raw == null || raw.isEmpty) return '';
    return raw
        .replaceAll(RegExp(r'~!.*?!~', dotAll: true), ' ')
        .replaceAll(RegExp(r'img\d*%?\([^)]*\)'), ' ')
        .replaceAll(RegExp(r'<[^>]+>'), ' ')
        .replaceAll(RegExp(r'```[\s\S]*?```'), ' ')
        .replaceAll(RegExp(r'!\[[^\]]*\]\([^)]*\)'), ' ')
        .replaceAllMapped(
          RegExp(r'\[([^\]]+)\]\([^)]*\)'),
          (m) => m.group(1) ?? '',
        )
        .replaceAll(RegExp(r'~~~'), ' ')
        .replaceAll(RegExp(r'^#{1,6}\s*', multiLine: true), '')
        .replaceAll(RegExp(r'^>\s?', multiLine: true), '')
        .replaceAll(RegExp(r'^---+', multiLine: true), ' ')
        .replaceAll(RegExp(r'(\*\*|__)'), '')
        .replaceAll('`', '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }
}

class ForumPage {
  final List<ForumThread> items;
  final bool hasNext;

  const ForumPage(this.items, {this.hasNext = false});
}

class ForumOverview {
  final List<ForumThread> pinned;
  final List<ForumThread> recent;
  final List<ForumThread> release;
  final List<ForumThread> created;

  const ForumOverview({
    this.pinned = const [],
    this.recent = const [],
    this.release = const [],
    this.created = const [],
  });

  bool get isEmpty =>
      pinned.isEmpty && recent.isEmpty && release.isEmpty && created.isEmpty;
}

class ForumComment {
  final String id;
  final String threadId;
  final UserBrief? user;
  final String text;
  final String? html;
  int likeCount;
  bool isLiked;
  final bool isLocked;
  final int createdAt;
  final String? siteUrl;
  final List<ForumComment> children;

  ForumComment({
    required this.id,
    required this.threadId,
    this.user,
    this.text = '',
    this.html,
    this.likeCount = 0,
    this.isLiked = false,
    this.isLocked = false,
    this.createdAt = 0,
    this.siteUrl,
    this.children = const [],
  });
}

class ForumCommentPage {
  final List<ForumComment> items;
  final bool hasNext;

  const ForumCommentPage(this.items, {this.hasNext = false});
}

const forumReleaseCategoryId = 5;

const forumAnnouncementsCategoryId = 13;

const anilistForumCategories = <ForumCategory>[
  ForumCategory(7, 'General'),
  ForumCategory(1, 'Anime'),
  ForumCategory(2, 'Manga'),
  ForumCategory(forumReleaseCategoryId, 'Release Discussion'),
  ForumCategory(forumAnnouncementsCategoryId, 'Site Announcements'),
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
