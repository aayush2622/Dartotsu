import '../../../Core/Preferences/PrefManager.dart';
import '../../../Core/Services/Model/Media.dart';
import '../../../Screen/Settings/Sync/Data/SyncAdapter.dart';
import '../../../Screen/Settings/Sync/Data/SyncModels.dart';
import 'Client.dart';
import 'Data/Mapper.dart';
import 'Mutations.dart';
import 'Queries.dart';

class ComickSync extends SyncAdapter {
  final ComickQueries queries;
  final ComickMutations mutations;

  ComickSync(this.queries, this.mutations);

  static const _hidKey = 'comickSyncHids';

  /// Sync keys ids by number and Comick's are text, so the way back is kept.
  late final _hids = <int, String>{
    for (final e
        in (loadCustomData<Map<String, dynamic>>(_hidKey) ?? const {}).entries)
      int.parse(e.key): '${e.value}',
  };

  final _titles = <String, String>{};

  void _keep(Map<int, String> found) {
    if (found.entries.every((e) => _hids[e.key] == e.value)) return;
    _hids.addAll(found);
    saveCustomData(_hidKey, {for (final e in _hids.entries) '${e.key}': e.value});
  }

  Map<String, int> _extraIds(Media media) => {
    SyncKey.anilist: ?comickExtras[media]?.anilistId,
    SyncKey.mal: ?comickExtras[media]?.malId,
    SyncKey.mangabaka: ?comickExtras[media]?.mangabakaId,
    SyncKey.mangaupdates: ?_seriesId(comickExtras[media]?.mangaUpdatesId),
  };

  @override
  bool get canResolve => true;

  @override
  List<String> get resolveKeys => const [
    SyncKey.mal,
    SyncKey.anilist,
    SyncKey.mangaupdates,
    SyncKey.mangabaka,
  ];

  @override
  void noteTitle(String from, int ref, String title) =>
      _titles['$from:$ref'] = title;

  @override
  Future<(Map<int, int>, int)> resolveBy(
    String from,
    List<int> ids, {
    required bool anime,
  }) async {
    final out = <int, int>{};
    var requests = 0;
    try {
      for (final ref in ids) {
        final title = _titles['$from:$ref'];
        if (title == null) continue;
        requests++;
        for (final m in await queries.findByTitle(title, anime: anime)) {
          if (_extraIds(m)[from] != ref) continue;
          final hid = comickHid(m);
          final k = _keyOf(hid);
          if (k == null) continue;
          _keep({k: hid});
          out[ref] = k;
          break;
        }
      }
    } on ComickException catch (e) {
      throw syncError(e, status: e.status);
    }
    return (out, requests);
  }

  @override
  String get key => SyncKey.comick;

  @override
  bool supports({required bool anime}) => true;

  @override
  List<SyncLimit> get limits => const [SyncLimit(50, Duration(minutes: 1))];

  int? _keyOf(String hid) => syncSlugKey(hid);

  /// A MangaUpdates series id from its url slug. Shorter values are the retired numeric ids.
  int? _seriesId(String? slug) =>
      slug == null || slug.length < 7 ? null : int.tryParse(slug, radix: 36);

  @override
  Future<List<SyncItem>> library({required bool anime}) async {
    try {
      queries.invalidateLibrary();
      final media = await queries.library(anime: anime);
      final out = <SyncItem>[];
      final seen = <int, String>{};
      for (final m in media) {
        final hid = comickHid(m);
        final k = _keyOf(hid);
        if (k == null) continue;
        seen[k] = hid;
        out.add(
          SyncItem.fromMedia(m, {
            SyncKey.comick: k,
            ..._extraIds(m),
          }).copy(id: '$k'),
        );
      }
      _keep(seen);
      return out;
    } on ComickException catch (e) {
      throw syncError(e, status: e.status);
    }
  }

  @override
  String? targetId(int native, {required bool anime}) =>
      _hids[native] ?? '$native';

  @override
  int? nativeId(String id) => int.tryParse(id) ?? _keyOf(id);

  @override
  Future<int> write(List<SyncOp> batch, {required bool anime}) async {
    try {
      for (final op in batch) {
        final targetHid = _hids[int.tryParse(op.targetId)] ?? op.targetId;
        await mutations.saveEntry(
          op.want.toMedia(anime: anime, idOverride: targetHid)
            ..userListId = op.have?.listId,
          exists: op.existsHint,
        );
      }
    } on ComickException catch (e) {
      throw syncError(e, status: e.status);
    }
    return batch.length;
  }

  @override
  Map<String, int> idsOf(Media media) => {
    ...super.idsOf(media),
    ..._extraIds(media),
  };

  @override
  Future<void> finish() async => queries.invalidateLibrary();
}
