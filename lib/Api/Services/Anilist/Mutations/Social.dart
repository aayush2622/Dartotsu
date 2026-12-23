part of '../Mutations.dart';

extension on AnilistMutations {
  Future<bool> _run(String query, Map<String, dynamic> variables) async {
    try {
      await client.query(query, variables: variables, showErrors: true);
      return true;
    } on AnilistException {
      return false;
    }
  }

  Future<Map<String, dynamic>?> _rateReview(int id, String rating) async {
    try {
      final data = await client.query(
        r'''
mutation ($id: Int, $rating: ReviewRating) {
  RateReview(reviewId: $id, rating: $rating) { id rating ratingAmount userRating }
}''',
        variables: {'id': id, 'rating': rating},
        showErrors: true,
      );
      return data['RateReview'] as Map<String, dynamic>?;
    } on AnilistException {
      return null;
    }
  }

  Future<bool?> _toggleFollow(String userId) async {
    try {
      final data = await client.query(
        r'''
mutation ($id: Int) {
  ToggleFollow(userId: $id) { id isFollowing isFollower }
}''',
        variables: {'id': int.parse(userId)},
        showErrors: true,
      );
      return (data['ToggleFollow'] as Map?)?['isFollowing'] as bool?;
    } on AnilistException {
      return null;
    }
  }

  Future<bool> _toggleLike(String id, bool reply) => _run(
    r'''
mutation ($id: Int, $type: LikeableType) {
  ToggleLikeV2(id: $id, type: $type) { __typename }
}''',
    {'id': int.parse(id), 'type': reply ? 'ACTIVITY_REPLY' : 'ACTIVITY'},
  );

  Future<bool> _toggleSubscription(String activityId, bool subscribe) => _run(
    r'''
mutation ($id: Int, $subscribe: Boolean) {
  ToggleActivitySubscription(activityId: $id, subscribe: $subscribe) { __typename }
}''',
    {'id': int.parse(activityId), 'subscribe': subscribe},
  );

  Future<bool> _postActivity(String text, String? edit) => _run(
    r'''
mutation ($id: Int, $text: String) {
  SaveTextActivity(id: $id, text: $text) { id }
}''',
    {'id': ?_int(edit), 'text': anilistSafeText(text)},
  );

  Future<bool> _postMessage(
    String userId,
    String text,
    String? edit,
    bool isPrivate,
  ) => _run(
    r'''
mutation ($id: Int, $recipient: Int, $message: String, $private: Boolean) {
  SaveMessageActivity(id: $id, recipientId: $recipient, message: $message, private: $private) { id }
}''',
    {
      'id': ?_int(edit),
      'recipient': int.parse(userId),
      'message': anilistSafeText(text),
      'private': isPrivate,
    },
  );

  Future<bool> _postReply(String activityId, String text, String? edit) => _run(
    r'''
mutation ($id: Int, $activityId: Int, $text: String) {
  SaveActivityReply(id: $id, activityId: $activityId, text: $text) { id }
}''',
    {
      'id': ?_int(edit),
      'activityId': int.parse(activityId),
      'text': anilistSafeText(text),
    },
  );

  Future<bool> _deleteActivity(String id) => _run(
    r'''
mutation ($id: Int) { DeleteActivity(id: $id) { deleted } }''',
    {'id': int.parse(id)},
  );

  Future<bool> _deleteReply(String id) => _run(
    r'''
mutation ($id: Int) { DeleteActivityReply(id: $id) { deleted } }''',
    {'id': int.parse(id)},
  );

  int? _int(String? value) => value == null ? null : int.tryParse(value);

  Future<String?> _saveForumThread(
    String? id,
    String title,
    String body,
    List<int> categories,
    List<int> mediaCategories,
  ) async {
    try {
      final tag = mediaCategories.isNotEmpty;
      final data = await client.query(
        tag
            ? r'''
mutation ($id: Int, $title: String, $body: String, $categories: [Int], $mediaCategories: [Int]) {
  SaveThread(id: $id, title: $title, body: $body, categories: $categories, mediaCategories: $mediaCategories) { id }
}'''
            : r'''
mutation ($id: Int, $title: String, $body: String, $categories: [Int]) {
  SaveThread(id: $id, title: $title, body: $body, categories: $categories) { id }
}''',
        variables: {
          'id': ?_int(id),
          'title': title.trim(),
          'body': anilistSafeText(body),
          'categories': categories,
          if (tag) 'mediaCategories': mediaCategories,
        },
      );
      final saved = (data['SaveThread'] as Map?)?['id'];
      return saved == null ? null : '$saved';
    } on AnilistException {
      return null;
    }
  }

  Future<bool> _deleteForumThread(String id) => _run(
    r'''
mutation ($id: Int) { DeleteThread(id: $id) { deleted } }''',
    {'id': int.parse(id)},
  );

  Future<String?> _saveForumComment(
    String? id,
    String threadId,
    String? parentId,
    String text,
  ) async {
    try {
      final data = await client.query(
        r'''
mutation ($id: Int, $threadId: Int, $parentCommentId: Int, $comment: String) {
  SaveThreadComment(id: $id, threadId: $threadId, parentCommentId: $parentCommentId, comment: $comment) { id }
}''',
        variables: {
          'id': ?_int(id),
          'threadId': int.parse(threadId),
          'parentCommentId': ?_int(parentId),
          'comment': anilistSafeText(text),
        },
      );
      final saved = (data['SaveThreadComment'] as Map?)?['id'];
      return saved == null ? null : '$saved';
    } on AnilistException {
      return null;
    }
  }

  Future<bool> _deleteForumComment(String id) => _run(
    r'''
mutation ($id: Int) { DeleteThreadComment(id: $id) { deleted } }''',
    {'id': int.parse(id)},
  );

  Future<bool> _toggleForumLike(String id, bool comment) => _run(
    r'''
mutation ($id: Int, $type: LikeableType) {
  ToggleLikeV2(id: $id, type: $type) { __typename }
}''',
    {'id': int.parse(id), 'type': comment ? 'THREAD_COMMENT' : 'THREAD'},
  );

  Future<bool> _toggleForumSubscription(String id, bool subscribe) => _run(
    r'''
mutation ($id: Int, $subscribe: Boolean) {
  ToggleThreadSubscription(threadId: $id, subscribe: $subscribe) { id }
}''',
    {'id': int.parse(id), 'subscribe': subscribe},
  );
}
