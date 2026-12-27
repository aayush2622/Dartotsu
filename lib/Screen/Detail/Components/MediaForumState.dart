import '../../../Logger.dart';

import '../../../Core/Services/MediaService.dart';
import '../../../Core/Services/Model/Media.dart';
import '../../../Core/State/State.dart';
import '../../../Utils/Lru.dart';
import '../../../Widgets/Components/ScreenState.dart';
import '../../Social/SocialNavigation.dart';

class MediaForumState extends ScreenState {
  final MediaService service;
  final Media media;

  static const preview = 4;
  static const _ttl = Duration(minutes: 5);
  static final _cache = Lru<String, ({ForumPage page, DateTime at})>(20);

  static void forget(MediaService service, Media media) =>
      _cache.remove('${service.id}/${media.id}');

  String get _key => '${service.id}/${media.id}';

  MediaForumState(this.service, this.media) {
    final hit = _cache[_key];
    if (hit == null || DateTime.now().difference(hit.at) > _ttl) return;
    items.addAll(hit.page.items);
    hasNext.value = hit.page.hasNext;
    started.value = true;
  }

  SocialScreenView? get view => service.socialView;

  final items = <ForumThread>[].liveList;
  final loading = false.live;
  final failed = false.live;
  final hasNext = false.live;
  final started = false.live;

  Future<void> ensure() async {
    if (!started.value) await load();
  }

  Future<void> load() async {
    final social = view;
    if (social == null || !social.hasForum) return;
    started.value = true;
    loading.value = true;
    failed.value = false;
    try {
      final page = await social.mediaThreads(media.id, perPage: preview);
      items
        ..clear()
        ..addAll(page.items);
      hasNext.value = page.hasNext;
      _cache[_key] = (page: page, at: DateTime.now());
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

  Future<void> openAll() async {
    await openMediaThreads(context, service, media, initial: items.toList());
    if (mounted && _cache[_key] == null) await load();
  }

  Future<void> create() async {
    final id = await createMediaThread(context, service, media);
    if (!mounted || id == null) return;
    await load();
  }
}
