// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../Media.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Media _$MediaFromJson(Map<String, dynamic> json) => Media(
  anime: json['anime'] == null
      ? null
      : Anime.fromJson(json['anime'] as Map<String, dynamic>),
  manga: json['manga'] == null
      ? null
      : Manga.fromJson(json['manga'] as Map<String, dynamic>),
  id: json['id'] as String,
  name: json['name'] as String?,
  nameRomaji: json['nameRomaji'] as String?,
  userPreferredName: json['userPreferredName'] as String?,
  cover: json['cover'] as String?,
  banner: json['banner'] as String?,
  relation: json['relation'] as String?,
  favourites: (json['favourites'] as num?)?.toInt(),
  minimal: json['minimal'] as bool? ?? false,
  isAdult: json['isAdult'] as bool? ?? false,
  isFav: json['isFav'] as bool? ?? false,
  userListId: (json['userListId'] as num?)?.toInt(),
  isListPrivate: json['isListPrivate'] as bool? ?? false,
  notes: json['notes'] as String?,
  userProgress: (json['userProgress'] as num?)?.toInt(),
  userVolume: (json['userVolume'] as num?)?.toInt(),
  userStatus: json['userStatus'] as String?,
  userScore: (json['userScore'] as num?)?.toInt() ?? 0,
  userRepeat: (json['userRepeat'] as num?)?.toInt() ?? 0,
  userUpdatedAt: (json['userUpdatedAt'] as num?)?.toInt(),
  userAddedAt: (json['userAddedAt'] as num?)?.toInt(),
  userWatchedAt: (json['userWatchedAt'] as num?)?.toInt(),
  userStartedAt: json['userStartedAt'] == null
      ? null
      : Date.fromJson(json['userStartedAt'] as Map<String, dynamic>),
  userCompletedAt: json['userCompletedAt'] == null
      ? null
      : Date.fromJson(json['userCompletedAt'] as Map<String, dynamic>),
  status: json['status'] as String?,
  format: json['format'] as String?,
  source: json['source'] as String?,
  countryOfOrigin: json['countryOfOrigin'] as String?,
  meanScore: (json['meanScore'] as num?)?.toInt(),
  totalVolumes: (json['totalVolumes'] as num?)?.toInt(),
  genres:
      (json['genres'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  description: json['description'] as String?,
  synonyms:
      (json['synonyms'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  trailer: json['trailer'] as String?,
  startDate: json['startDate'] == null
      ? null
      : Date.fromJson(json['startDate'] as Map<String, dynamic>),
  endDate: json['endDate'] == null
      ? null
      : Date.fromJson(json['endDate'] as Map<String, dynamic>),
  popularity: (json['popularity'] as num?)?.toInt(),
  timeUntilAiring: (json['timeUntilAiring'] as num?)?.toInt(),
  shareLink: json['shareLink'] as String,
  cameFromContinue: json['cameFromContinue'] as bool? ?? false,
  isLocal: json['isLocal'] as bool? ?? false,
  malId: (json['malId'] as num?)?.toInt(),
);

Map<String, dynamic> _$MediaToJson(Media instance) => <String, dynamic>{
  'id': instance.id,
  'anime': instance.anime,
  'manga': instance.manga,
  'name': instance.name,
  'nameRomaji': instance.nameRomaji,
  'userPreferredName': instance.userPreferredName,
  'cover': instance.cover,
  'banner': instance.banner,
  'relation': instance.relation,
  'favourites': instance.favourites,
  'minimal': instance.minimal,
  'isAdult': instance.isAdult,
  'isFav': instance.isFav,
  'userListId': instance.userListId,
  'isListPrivate': instance.isListPrivate,
  'notes': instance.notes,
  'userProgress': instance.userProgress,
  'userVolume': instance.userVolume,
  'userStatus': instance.userStatus,
  'userScore': instance.userScore,
  'userRepeat': instance.userRepeat,
  'userUpdatedAt': instance.userUpdatedAt,
  'userAddedAt': instance.userAddedAt,
  'userWatchedAt': instance.userWatchedAt,
  'userStartedAt': instance.userStartedAt,
  'userCompletedAt': instance.userCompletedAt,
  'status': instance.status,
  'format': instance.format,
  'source': instance.source,
  'countryOfOrigin': instance.countryOfOrigin,
  'meanScore': instance.meanScore,
  'totalVolumes': instance.totalVolumes,
  'genres': instance.genres,
  'tags': instance.tags,
  'description': instance.description,
  'synonyms': instance.synonyms,
  'trailer': instance.trailer,
  'startDate': instance.startDate,
  'endDate': instance.endDate,
  'popularity': instance.popularity,
  'timeUntilAiring': instance.timeUntilAiring,
  'shareLink': instance.shareLink,
  'cameFromContinue': instance.cameFromContinue,
  'isLocal': instance.isLocal,
  'malId': instance.malId,
};
