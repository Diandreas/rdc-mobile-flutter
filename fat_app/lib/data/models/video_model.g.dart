// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoModel _$VideoModelFromJson(Map<String, dynamic> json) => VideoModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String,
      url: json['url'] as String,
      youtubeId: json['youtube_id'] as String?,
      duration: (json['duration'] as num?)?.toInt(),
      category:
          CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      isFeatured: json['is_featured'] as bool,
      publishedAt: json['published_at'] as String,
      createdAt: json['created_at'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      author: json['author'] as String?,
      viewsCount: (json['viewsCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$VideoModelToJson(VideoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'url': instance.url,
      'youtube_id': instance.youtubeId,
      'duration': instance.duration,
      'category': instance.category,
      'is_featured': instance.isFeatured,
      'published_at': instance.publishedAt,
      'created_at': instance.createdAt,
      'thumbnailUrl': instance.thumbnailUrl,
      'author': instance.author,
      'viewsCount': instance.viewsCount,
    };
