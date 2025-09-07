// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StatsModel _$StatsModelFromJson(Map<String, dynamic> json) => StatsModel(
      totalSpeeches: (json['totalSpeeches'] as num).toInt(),
      totalNews: (json['totalNews'] as num).toInt(),
      totalVideos: (json['totalVideos'] as num).toInt(),
      totalPhotos: (json['totalPhotos'] as num).toInt(),
      totalQuotes: (json['totalQuotes'] as num).toInt(),
      totalCategories: (json['totalCategories'] as num).toInt(),
      speechesByYear: Map<String, int>.from(json['speechesByYear'] as Map),
      newsByCategory: Map<String, int>.from(json['newsByCategory'] as Map),
      videosByCategory: Map<String, int>.from(json['videosByCategory'] as Map),
      photosByCategory: Map<String, int>.from(json['photosByCategory'] as Map),
      lastUpdate: DateTime.parse(json['lastUpdate'] as String),
    );

Map<String, dynamic> _$StatsModelToJson(StatsModel instance) =>
    <String, dynamic>{
      'totalSpeeches': instance.totalSpeeches,
      'totalNews': instance.totalNews,
      'totalVideos': instance.totalVideos,
      'totalPhotos': instance.totalPhotos,
      'totalQuotes': instance.totalQuotes,
      'totalCategories': instance.totalCategories,
      'speechesByYear': instance.speechesByYear,
      'newsByCategory': instance.newsByCategory,
      'videosByCategory': instance.videosByCategory,
      'photosByCategory': instance.photosByCategory,
      'lastUpdate': instance.lastUpdate.toIso8601String(),
    };
