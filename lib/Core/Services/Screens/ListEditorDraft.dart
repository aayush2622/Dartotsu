import '../Api/Progress.dart';
import '../Model/Date.dart';
import '../Model/Media.dart';
import '../../State/State.dart';

class ListEditorDraft {
  final status = ''.live;
  final progress = 0.live;
  final volume = 0.live;
  final score = 0.live;
  final isPrivate = false.live;
  final hiddenFromStatusLists = false.live;
  final repeat = 0.live;
  final notes = ''.live;
  final startedAt = Live<Date?>(null);
  final completedAt = Live<Date?>(null);
  final customLists = <String, bool>{}.liveMap;
  final advancedScores = <String, double>{}.liveMap;
  bool advancedEdited = false;

  ListEditorDraft(
    Media media, {
    Map<String, bool> customLists = const {},
    Map<String, double> advancedScores = const {},
  }) {
    status.value = media.userStatus ?? 'PLANNING';
    progress.value = media.userProgress ?? 0;
    volume.value = media.userVolume ?? 0;
    score.value = media.userScore ?? 0;
    isPrivate.value = media.isListPrivate;
    hiddenFromStatusLists.value = media.hiddenFromStatusLists ?? false;
    repeat.value = media.userRepeat;
    notes.value = media.notes ?? '';
    startedAt.value = media.userStartedAt;
    completedAt.value = media.userCompletedAt;
    this.customLists.addAll(customLists);
    this.advancedScores.addAll(advancedScores);
  }

  List<String> get selectedCustomLists => [
    for (final e in customLists.entries)
      if (e.value) e.key,
  ];

  void Function() snapshot(Media media) {
    final status = media.userStatus;
    final progress = media.userProgress;
    final volume = media.userVolume;
    final score = media.userScore;
    final isPrivate = media.isListPrivate;
    final hidden = media.hiddenFromStatusLists;
    final repeat = media.userRepeat;
    final notes = media.notes;
    final startedAt = media.userStartedAt;
    final completedAt = media.userCompletedAt;
    final advanced = media.advancedScores;
    final advancedEdit = media.advancedScoresEdited;
    return () => media
      ..advancedScores = advanced
      ..advancedScoresEdited = advancedEdit
      ..userStatus = status
      ..userProgress = progress
      ..userVolume = volume
      ..userScore = score
      ..isListPrivate = isPrivate
      ..hiddenFromStatusLists = hidden
      ..userRepeat = repeat
      ..notes = notes
      ..userStartedAt = startedAt
      ..userCompletedAt = completedAt;
  }

  void applyTo(Media media) {
    final finishing =
        progress.value > (media.userProgress ?? 0) &&
        !const {'DROPPED', 'PAUSED', 'REPEATING'}.contains(status.value) &&
        reachesEnd(media, progress.value);
    final nextStatus = finishing ? 'COMPLETED' : status.value;
    final completing =
        nextStatus == 'COMPLETED' && media.userStatus != 'COMPLETED';
    var nextStarted = startedAt.value;
    var nextCompleted = completedAt.value;
    if (completing && finishing && nextStarted?.year == null) {
      nextStarted = currentDate();
    }
    if (completing && nextCompleted?.year == null) {
      nextCompleted = currentDate();
    }
    media
      ..userStatus = nextStatus
      ..userProgress = progress.value
      ..userVolume = volume.value
      ..userScore = score.value
      ..isListPrivate = isPrivate.value
      ..hiddenFromStatusLists = hiddenFromStatusLists.value
      ..userRepeat = repeat.value
      ..notes = notes.value
      ..userStartedAt = nextStarted
      ..userCompletedAt = nextCompleted;
    if (advancedEdited) {
      media
        ..advancedScores = {...advancedScores}
        ..advancedScoresEdited = true;
    }
  }
}
