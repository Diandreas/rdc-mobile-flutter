// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoModel _$VideoModelFromJson(Map<String, dynamic> json) => VideoModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      slug: json['slug'] as String,
      description: json['description'] as String?,
      videoUrl: json['video_url'] as String?,
      youtubeId: json['youtube_id'] as String?,
      vimeoId: json['vimeo_id'] as String?,
      duration: (json['duration'] as num?)?.toInt(),
      formattedDuration: json['formatted_duration'] as String?,
      quality: json['quality'] as String?,
      resolution: json['resolution'] as String?,
      fileSize: json['file_size'] as String?,
      isFeatured: json['is_featured'] as bool,
      isPublished: json['is_published'] as bool,
      viewsCount: (json['views_count'] as num).toInt(),
      sharesCount: (json['shares_count'] as num).toInt(),
      likesCount: (json['likes_count'] as num).toInt(),
      publishedAt: json['published_at'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      category: json['category'] == null
          ? null
          : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      tags: (json['tags'] as List<dynamic>?)
          ?.map((e) => TagModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      thumbnail: json['thumbnail'] as String?,
      thumbnailThumb: json['thumbnail_thumb'] as String?,
      thumbnailMedium: json['thumbnail_medium'] as String?,
      thumbnailLarge: json['thumbnail_large'] as String?,
    );

Map<String, dynamic> _$VideoModelToJson(VideoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'slug': instance.slug,
      'description': instance.description,
      'video_url': instance.videoUrl,
      'youtube_id': instance.youtubeId,
      'vimeo_id': instance.vimeoId,
      'duration': instance.duration,
      'formatted_duration': instance.formattedDuration,
      'quality': instance.quality,
      'resolution': instance.resolution,
      'file_size': instance.fileSize,
      'is_featured': instance.isFeatured,
      'is_published': instance.isPublished,
      'views_count': instance.viewsCount,
      'shares_count': instance.sharesCount,
      'likes_count': instance.likesCount,
      'published_at': instance.publishedAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'category': instance.category,
      'tags': instance.tags,
      'thumbnail': instance.thumbnail,
      'thumbnail_thumb': instance.thumbnailThumb,
      'thumbnail_medium': instance.thumbnailMedium,
      'thumbnail_large': instance.thumbnailLarge,
    };

