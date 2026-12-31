part of '../Mutations.dart';

extension on AnilistMutations {
  Future<void> _editList(Media media, {List<String>? customList}) async {
    final start = media.userStartedAt;
    final completed = media.userCompletedAt;

    final query = '''
mutation (
  \$mediaId: Int, \$progress: Int, \$private: Boolean, \$hidden: Boolean, \$repeat: Int,
  \$notes: String, \$customLists: [String], \$scoreRaw: Int,
  \$status: MediaListStatus, \$startedAt: FuzzyDateInput, \$completedAt: FuzzyDateInput,
  \$advancedScores: [Float]
) {
  SaveMediaListEntry(
    mediaId: \$mediaId, progress: \$progress, repeat: \$repeat, notes: \$notes,
    private: \$private, hiddenFromStatusLists: \$hidden, scoreRaw: \$scoreRaw, status: \$status,
    startedAt: \$startedAt, completedAt: \$completedAt, customLists: \$customLists,
    advancedScores: \$advancedScores
  ) {
    id status progress
  }
}''';

    final variables = <String, dynamic>{
      'mediaId': int.parse(media.id),
      'private': media.isListPrivate,
      'hidden': ?media.hiddenFromStatusLists,
      if (media.userProgress != null) 'progress': media.userProgress,
      if (media.userScore != null && media.userScore != 0)
        'scoreRaw': media.userScore,
      if (media.userRepeat != 0) 'repeat': media.userRepeat,
      if (media.notes != null) 'notes': anilistSafeText(media.notes!),
      if (media.userStatus != null) 'status': media.userStatus,
      'customLists': ?customList,
      if (start?.year != null) 'startedAt': _fuzzy(start!),
      if (completed?.year != null) 'completedAt': _fuzzy(completed!),
      if (media.advancedScoresEdited)
        'advancedScores': [...?media.advancedScores?.values],
    };

    await client.query(query, variables: variables, showErrors: true);
    media.advancedScoresEdited = false;
    _signalRefresh();
  }
}

Map<String, int?> _fuzzy(Date d) => {
  'year': d.year,
  'month': d.month,
  'day': d.day,
};
