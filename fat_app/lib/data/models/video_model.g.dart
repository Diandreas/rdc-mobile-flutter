// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoModel _$VideoModelFromJson(Map<String, dynamic> json) => VideoModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String?,
      url: json['video_url'] as String?,
      directUrl: json['url'] as String?,
      youtubeId: json['youtube_id'] as String?,
      duration: (json['duration'] as num?)?.toInt(),
      category: json['category'] == null
          ? null
          : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      isFeatured: json['is_featured'] as bool,
      publishedAt: json['published_at'] as String?,
      createdAt: json['created_at'] as String,
      thumbnailUrl: json['thumbnail_url'] as String?,
      author: json['author'] as String?,
      viewsCount: (json['views_count'] as num?)?.toInt(),
      quality: json['quality'] as String?,
      location: json['location'] as String?,
      eventType: json['event_type'] as String?,
      recordedDate: json['recorded_date'] as String?,
      isPublished: json['is_published'] as bool?,
      sharesCount: (json['shares_count'] as num?)?.toInt(),
      slug: json['slug'] as String?,
    );

Map<String, dynamic> _$VideoModelToJson(VideoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'video_url': instance.url,
      'url': instance.directUrl,
      'youtube_id': instance.youtubeId,
      'duration': instance.duration,
      'category': instance.category,
      'is_featured': instance.isFeatured,
      'published_at': instance.publishedAt,
      'created_at': instance.createdAt,
      'thumbnail_url': instance.thumbnailUrl,
      'author': instance.author,
      'views_count': instance.viewsCount,
      'quality': instance.quality,
      'location': instance.location,
      'event_type': instance.eventType,
      'recorded_date': instance.recordedDate,
      'is_published': instance.isPublished,
      'shares_count': instance.sharesCount,
      'slug': instance.slug,
    };
