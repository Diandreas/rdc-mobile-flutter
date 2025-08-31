// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speech_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SpeechModel _$SpeechModelFromJson(Map<String, dynamic> json) => SpeechModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      slug: json['slug'] as String,
      excerpt: json['excerpt'] as String?,
      content: json['content'] as String,
      location: json['location'] as String?,
      eventType: json['event_type'] as String?,
      speechDate: json['speech_date'] as String,
      speechTime: json['speech_time'] as String?,
      audioUrl: json['audio_url'] as String?,
      videoUrl: json['video_url'] as String?,
      youtubeId: json['youtube_id'] as String?,
      duration: (json['duration'] as num?)?.toInt(),
      formattedDuration: json['formatted_duration'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
      isFeatured: json['is_featured'] as bool,
      isPublished: json['is_published'] as bool,
      viewsCount: (json['views_count'] as num).toInt(),
      sharesCount: (json['shares_count'] as num).toInt(),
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
      documents: (json['documents'] as List<dynamic>?)
          ?.map((e) => DocumentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SpeechModelToJson(SpeechModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'slug': instance.slug,
      'excerpt': instance.excerpt,
      'content': instance.content,
      'location': instance.location,
      'event_type': instance.eventType,
      'speech_date': instance.speechDate,
      'speech_time': instance.speechTime,
      'audio_url': instance.audioUrl,
      'video_url': instance.videoUrl,
      'youtube_id': instance.youtubeId,
      'duration': instance.duration,
      'formatted_duration': instance.formattedDuration,
      'metadata': instance.metadata,
      'is_featured': instance.isFeatured,
      'is_published': instance.isPublished,
      'views_count': instance.viewsCount,
      'shares_count': instance.sharesCount,
      'published_at': instance.publishedAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'category': instance.category,
      'tags': instance.tags,
      'thumbnail': instance.thumbnail,
      'thumbnail_thumb': instance.thumbnailThumb,
      'documents': instance.documents,
    };

DocumentModel _$DocumentModelFromJson(Map<String, dynamic> json) =>
    DocumentModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      url: json['url'] as String,
      mimeType: json['mime_type'] as String,
      size: json['size'] as String,
    );

Map<String, dynamic> _$DocumentModelToJson(DocumentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'url': instance.url,
      'mime_type': instance.mimeType,
      'size': instance.size,
    };

