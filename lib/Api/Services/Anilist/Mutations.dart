import '../../../Core/Preferences/Incognito.dart';
import '../../../Core/Services/Api/Mutations.dart';
import '../../../Core/Services/Api/Progress.dart';
import '../../../Core/Services/Model/Date.dart';
import '../../../Core/Services/Model/Media.dart';
import '../../../Utils/Functions/RefreshController.dart';
import '../../../Utils/Functions/SnackBar.dart';
import 'Client.dart';
import 'AnilistService.dart';
import 'Data/Sanitize.dart';
import '../../../Core/State/State.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';

part 'Mutations/DeleteFromList.dart';
part 'Mutations/EditList.dart';
part 'Mutations/Favourite.dart';
part 'Mutations/SetProgress.dart';
part 'Mutations/Social.dart';
part 'Mutations/UpdateSettings.dart';

class AnilistMutations extends Mutations {
  final AnilistClient client;
  final int? Function() userId;

  AnilistMutations(this.client, {required this.userId});

  @override
  Future<void> editList(Media media, {List<String>? customList}) async {
    if (incognitoBlocksEdits) {
      snackString(getString.incognitoEditsBlocked);
      return;
    }
    await _editList(media, customList: customList);
  }

  @override
  Future<void> deleteFromList(Media media) async {
    if (incognitoBlocksEdits) {
      snackString(getString.incognitoEditsBlocked);
      return;
    }
    await _deleteFromList(media);
  }

  @override
  bool canFavourite(Media media) => true;

  @override
  Future<bool?> toggleFavourite(Media media) => _toggleFavourite(media);

  Future<bool?> toggleFollow(String userId) => _toggleFollow(userId);

  Future<bool> toggleLike(String id, {bool reply = false}) =>
      _toggleLike(id, reply);

  Future<bool> toggleSubscription(String activityId, bool subscribe) =>
      _toggleSubscription(activityId, subscribe);

  Future<bool> postActivity(String text, {String? edit}) =>
      _postActivity(text, edit);

  Future<bool> postMessage(
    String userId,
    String text, {
    String? edit,
    bool isPrivate = false,
  }) => _postMessage(userId, text, edit, isPrivate);

  Future<bool> postReply(String activityId, String text, {String? edit}) =>
      _postReply(activityId, text, edit);

  Future<bool> deleteActivity(String id) => _deleteActivity(id);

  Future<bool> deleteReply(String id) => _deleteReply(id);

  Future<String?> saveForumThread({
    String? id,
    required String title,
    required String body,
    required List<int> categories,
    List<int> mediaCategories = const [],
  }) => _saveForumThread(id, title, body, categories, mediaCategories);

  Future<bool> deleteForumThread(String id) => _deleteForumThread(id);

  Future<String?> saveForumComment({
    String? id,
    required String threadId,
    String? parentId,
    required String text,
  }) => _saveForumComment(id, threadId, parentId, text);

  Future<bool> deleteForumComment(String id) => _deleteForumComment(id);

  Future<bool> toggleForumLike(String id, {bool comment = false}) =>
      _toggleForumLike(id, comment);

  Future<bool> toggleForumSubscription(String id, bool subscribe) =>
      _toggleForumSubscription(id, subscribe);

  Future<bool> updateSettings(Map<String, dynamic> changes) =>
      _updateSettings(changes);

  Future<bool> updateCustomLists({List<String>? anime, List<String>? manga}) =>
      _updateCustomLists(anime: anime, manga: manga);

  Future<bool> deleteCustomList(String name, {required bool anime}) =>
      _deleteCustomList(name, anime: anime);

  Future<Map<String, dynamic>?> rateReview(int id, String rating) =>
      _rateReview(id, rating);

  @override
  Future<void> setProgress(Media media, int progress) =>
      _setProgress(media, progress);
}

/// Tell every subscribed screen to revalidate after a successful write.
void _signalRefresh() => findBuilt<RefreshController>()?.all();
