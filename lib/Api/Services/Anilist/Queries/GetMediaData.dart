part of '../Queries.dart';

extension on AnilistQueries {
  Future<List<Media>> _getMediaBatch(List<String> ids) async {
    final numbers = [for (final id in ids) ?int.tryParse(id)];
    if (numbers.isEmpty) return const [];
    final data = await client.query(
      _queryMediaBatch(numbers),
      showErrors: false,
    );
    return [
      for (final m in (data['Page'] as Map?)?['media'] as List? ?? const [])
        if (m is Map<String, dynamic>) mapAnilistMedia(m),
    ];
  }

  Future<Media?> _getMedia(String id, {bool mal = false}) async {
    try {
      final data = await client.query(
        _queryMediaData(id, mal: mal),
        showErrors: mal,
      );
      final media = data['Media'] as Map<String, dynamic>?;
      return media == null ? null : mapAnilistMedia(media);
    } on AnilistException catch (e) {
      final numeric = int.tryParse(id);
      final cached = mal || numeric == null
          ? null
          : await _mediaIndex.findById(numeric);
      if (cached != null) return cached;
      if (!mal) {
        snackString(getString.serviceError(getString.anilist, e.message));
      }
      rethrow;
    }
  }
}

String _queryMediaBatch(List<int> ids) =>
    '''
{
  Page(perPage: ${ids.length}) {
    media(id_in: [${ids.join(',')}]) {
      $anilistMediaFragment
      startDate { year month day }
      endDate { year month day }
    }
  }
}''';

String _queryMediaData(String id, {bool mal = false}) =>
    '''
{
  Media(${mal ? 'idMal' : 'id'}: $id) {
    $anilistMediaFragment
    startDate { year month day }
    endDate { year month day }
  }
}''';
