part of '../Queries.dart';

const _forumThreadFields = '''
id
title
body
replyCount
viewCount
isLocked
isSticky
isSubscribed
likeCount
isLiked
repliedAt
createdAt
siteUrl
user { id name avatar { large } }
replyUser { id name avatar { large } }
categories { id name }
mediaCategories { id type title { userPreferred } }
''';

const _forumThreadDetailFields = '''
id
title
body
html: body(asHtml: true)
replyCount
viewCount
isLocked
isSticky
isSubscribed
likeCount
isLiked
repliedAt
createdAt
siteUrl
user { id name avatar { large } }
replyUser { id name avatar { large } }
categories { id name }
mediaCategories { id type title { userPreferred } }
''';

const _forumCommentFields = '''
id
threadId
comment
html: comment(asHtml: true)
likeCount
isLiked
isLocked
createdAt
siteUrl
user { id name avatar { large } }
childComments
''';

extension on AnilistQueries {
  Future<ForumPage> _forumThreads({
    required ForumFeed feed,
    int? categoryId,
    String? search,
    int page = 1,
  }) async {
    final sort = switch (feed) {
      ForumFeed.newest => 'ID_DESC',
      ForumFeed.search => 'SEARCH_MATCH',
      _ => 'REPLIED_AT_DESC',
    };
    final term = search?.trim();
    final data = await client.query(
      '''
query (\$page: Int, \$categoryId: Int, \$search: String, \$subscribed: Boolean, \$sort: [ThreadSort]) {
  Page(page: \$page, perPage: 20) {
    pageInfo { hasNextPage }
    threads(categoryId: \$categoryId, search: \$search, subscribed: \$subscribed, sort: \$sort) {
      $_forumThreadFields
    }
  }
}''',
      variables: {
        'page': page,
        'sort': [sort],
        'categoryId': ?categoryId,
        'search': ?(term == null || term.isEmpty ? null : term),
        'subscribed': ?(feed == ForumFeed.subscribed ? true : null),
      },
    );
    return mapForumPage(data['Page']);
  }

  Future<ForumPage> _mediaThreads(
    String mediaId, {
    int page = 1,
    int perPage = 20,
  }) async {
    final id = int.tryParse(mediaId);
    if (id == null) return const ForumPage([]);
    final data = await client.query(
      '''
query (\$page: Int, \$perPage: Int, \$mediaId: Int) {
  Page(page: \$page, perPage: \$perPage) {
    pageInfo { hasNextPage }
    threads(mediaCategoryId: \$mediaId, sort: REPLIED_AT_DESC) {
      $_forumThreadFields
    }
  }
}''',
      variables: {'page': page, 'perPage': perPage, 'mediaId': id},
    );
    return mapForumPage(data['Page']);
  }

  Future<ForumOverview> _forumOverview() async {
    final data = await client.query('''
query {
  pinned: Page(page: 1, perPage: 15) {
    threads(sort: IS_STICKY) { $_forumThreadFields }
  }
  recent: Page(page: 1, perPage: 8) {
    threads(sort: REPLIED_AT_DESC) { $_forumThreadFields }
  }
  release: Page(page: 1, perPage: 6) {
    threads(categoryId: $anilistForumReleaseCategoryId, sort: REPLIED_AT_DESC) { $_forumThreadFields }
  }
  created: Page(page: 1, perPage: 6) {
    threads(sort: ID_DESC) { $_forumThreadFields }
  }
}''');
    List<ForumThread> take(String key, {bool sticky = false}) {
      final items = mapForumPage(data[key]).items;
      if (!sticky) return items;
      return [
        for (final t in items)
          if (t.isSticky) t,
      ];
    }

    final pinned = take('pinned', sticky: true);
    final pinnedIds = {for (final t in pinned) t.id};
    List<ForumThread> rest(String key) => [
      for (final t in take(key))
        if (!pinnedIds.contains(t.id)) t,
    ];
    return ForumOverview(
      pinned: pinned,
      recent: rest('recent'),
      release: rest('release'),
      created: rest('created'),
    );
  }

  Future<({ForumThread? thread, ForumCommentPage comments})> _forumThread(
    String id, {
    int page = 1,
  }) async {
    final threadId = int.parse(id);
    final data = await client.query(
      '''
query (\$id: Int, \$page: Int) {
  Thread(id: \$id) { $_forumThreadDetailFields }
  Page(page: \$page, perPage: 20) {
    pageInfo { hasNextPage }
    threadComments(threadId: \$id, sort: ID) { $_forumCommentFields }
  }
}''',
      variables: {'id': threadId, 'page': page},
    );
    return (
      thread: mapForumThread(data['Thread']),
      comments: mapForumComments(data['Page'], id),
    );
  }
}
