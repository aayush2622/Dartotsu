import '../../../../Core/Services/MediaService.dart';
import '../../../../Core/Services/Model/Media.dart';
import '../../../../Core/ThemeManager/LanguageSwitcher.dart';
import '../Auth.dart';
import '../Data/Forum.dart' show anilistForumCategories;
import 'Settings.dart';

class AnilistSocialView extends SocialScreenView {
  AnilistSocialView(super.service);

  @override
  bool get hasStories => true;

  @override
  bool get hasForum => true;

  @override
  List<ForumCategory> get forumCategories => anilistForumCategories;

  @override
  AccountOptions? get accountOptions => AccountOptions(
    title: getString.anilistAccountOptions,
    build: AnilistSettingsView.accountOptions,
  );

  @override
  String? profileUrl(String name) => 'https://anilist.co/user/$name';

  static final _link = RegExp(
    r'anilist\.co/(anime|manga|user|character|staff|studio|activity)/([^/?#\s]+)',
  );
  static final _thread = RegExp(r'anilist\.co/forum/thread/(\d+)');

  @override
  AppLink? parseLink(String url) {
    final thread = _thread.firstMatch(url);
    if (thread != null) return AppLink(AppLinkKind.thread, thread.group(1)!);
    final m = _link.firstMatch(url);
    if (m == null) return null;
    final kind = AppLinkKind.values.firstWhere((k) => k.name == m.group(1));
    return AppLink(kind, m.group(2)!);
  }

  @override
  Future<SocialUser?> profile({String? id, String? name}) =>
      anilistAuth.queries.socialProfile(id: id, name: name);

  @override
  Future<List<ServiceNotification>> activityAlerts() =>
      anilistAuth.queries.activityAlerts();

  @override
  SocialProfile? cachedProfile(String id) =>
      anilistAuth.queries.cachedSocialBundle(id);

  @override
  Future<SocialProfile?> profileBundle({String? id, String? name}) =>
      anilistAuth.queries.socialBundle(id: id, name: name);

  @override
  Future<SocialFavourites> favourites(String userId) =>
      anilistAuth.queries.socialFavourites(userId);

  @override
  Future<UserPage> follows(
    String userId, {
    required bool followers,
    int page = 1,
  }) => anilistAuth.queries.follows(userId, followers: followers, page: page);

  @override
  Future<List<Media>> favouriteMedia(
    String userId, {
    required bool anime,
    int page = 1,
  }) => anilistAuth.queries.favouriteMedia(userId, anime: anime, page: page);

  @override
  Future<bool?> toggleFollow(String userId) =>
      anilistAuth.mutations.toggleFollow(userId);

  @override
  Future<ActivityPage> activities(
    ActivityScope scope, {
    String? userId,
    String? activityId,
    int page = 1,
  }) => anilistAuth.queries.activities(
    scope,
    userId: userId,
    activityId: activityId,
    page: page,
  );

  @override
  Future<ReplyPage> replies(String activityId, {int page = 1}) =>
      anilistAuth.queries.activityReplies(activityId, page: page);

  @override
  Future<bool> toggleLike(String id, {bool reply = false}) =>
      anilistAuth.mutations.toggleLike(id, reply: reply);

  @override
  Future<bool> toggleSubscription(String activityId, bool subscribe) =>
      anilistAuth.mutations.toggleSubscription(activityId, subscribe);

  @override
  Future<bool> postActivity(String text, {String? edit}) =>
      anilistAuth.mutations.postActivity(text, edit: edit);

  @override
  Future<bool> postMessage(
    String userId,
    String text, {
    String? edit,
    bool isPrivate = false,
  }) => anilistAuth.mutations.postMessage(
    userId,
    text,
    edit: edit,
    isPrivate: isPrivate,
  );

  @override
  Future<bool> postReply(String activityId, String text, {String? edit}) =>
      anilistAuth.mutations.postReply(activityId, text, edit: edit);

  @override
  Future<bool> deleteActivity(String id) =>
      anilistAuth.mutations.deleteActivity(id);

  @override
  Future<bool> deleteReply(String id) => anilistAuth.mutations.deleteReply(id);

  @override
  Future<UserStats?> stats(String userId) =>
      anilistAuth.queries.userStats(userId);

  @override
  Future<List<ActivityDay>> activityHistory(String userId) =>
      anilistAuth.queries.activityHistory(userId);

  @override
  Future<List<StoryGroup>> stories() => anilistAuth.queries.storyGroups();

  @override
  Future<Map<String, Media>> mediaByIds(List<String> ids) =>
      anilistAuth.queries.mediaByIds(ids);

  @override
  Future<ForumPage> forumThreads({
    required ForumFeed feed,
    int? categoryId,
    String? search,
    int page = 1,
  }) => anilistAuth.queries.forumThreads(
    feed: feed,
    categoryId: categoryId,
    search: search,
    page: page,
  );

  @override
  Future<ForumPage> mediaThreads(
    String mediaId, {
    int page = 1,
    int perPage = 20,
  }) => anilistAuth.queries.mediaThreads(mediaId, page: page, perPage: perPage);

  @override
  Future<ForumOverview> forumOverview() => anilistAuth.queries.forumOverview();

  @override
  Future<({ForumThread? thread, ForumCommentPage comments})> forumThread(
    String id, {
    int page = 1,
  }) => anilistAuth.queries.forumThread(id, page: page);

  @override
  Future<String?> saveForumThread({
    String? id,
    required String title,
    required String body,
    required List<int> categories,
    List<int> mediaCategories = const [],
  }) => anilistAuth.mutations.saveForumThread(
    id: id,
    title: title,
    body: body,
    categories: categories,
    mediaCategories: mediaCategories,
  );

  @override
  Future<bool> deleteForumThread(String id) =>
      anilistAuth.mutations.deleteForumThread(id);

  @override
  Future<String?> saveForumComment({
    String? id,
    required String threadId,
    String? parentId,
    required String text,
  }) => anilistAuth.mutations.saveForumComment(
    id: id,
    threadId: threadId,
    parentId: parentId,
    text: text,
  );

  @override
  Future<bool> deleteForumComment(String id) =>
      anilistAuth.mutations.deleteForumComment(id);

  @override
  Future<bool> toggleForumLike(String id, {bool comment = false}) =>
      anilistAuth.mutations.toggleForumLike(id, comment: comment);

  @override
  Future<bool> toggleForumSubscription(String id, bool subscribe) =>
      anilistAuth.mutations.toggleForumSubscription(id, subscribe);
}
