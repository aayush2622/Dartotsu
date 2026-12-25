import '../../../Logger.dart';

import '../../../Core/Services/MediaService.dart';
import '../../../Core/Services/Model/Media.dart';
import '../../../Core/State/State.dart';
import '../../../Widgets/Components/ScreenState.dart';
import '../../Social/SocialNavigation.dart';

class MediaForumState extends ScreenState {
  final MediaService service;
  final Media media;

  MediaForumState(this.service, this.media);

  SocialScreenView? get view => service.socialView;

  final items = <ForumThread>[].liveList;
  final loading = false.live;
  final failed = false.live;
  final hasNext = false.live;
  final started = false.live;

  static const preview = 4;

  Future<void> ensure() async {
    if (started.value) return;
    if (view == null || view!.hasForum != true) return;
    started.value = true;
    loading.value = true;
    await load();
  }

  Future<void> load() async {
    final social = view;
    if (social == null || !social.hasForum) {
      loading.value = false;
      return;
    }
    loading.value = true;
    failed.value = false;
    try {
      final page = await social.mediaThreads(media.id, perPage: preview);
      items
        ..clear()
        ..addAll(page.items);
      hasNext.value = page.hasNext;
    } catch (e, st) {
      logError('MediaForum', e, st);
      failed.value = true;
    } finally {
      loading.value = false;
    }
  }

  void open(ForumThread thread) =>
      openForumThread(context, service, thread.id, seed: thread);

  void openUser(UserBrief user) =>
      openProfile(context, service, id: user.id, user: user);

  void openCategory(ForumCategory category) =>
      openForum(context, service, categoryId: category.id);

  void openAll() =>
      openMediaThreads(context, service, media, initial: items.toList());

  Future<void> create() async {
    final id = await createMediaThread(context, service, media);
    if (!mounted || id == null) return;
    await load();
  }
}
