// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speech_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SpeechModel _$SpeechModelFromJson(Map<String, dynamic> json) => SpeechModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      excerpt: json['excerpt'] as String?,
      content: json['content'] as String,
      location: json['location'] as String?,
      eventType: json['eventType'] as String?,
      speechDate: json['speech_date'] as String,
      category:
          CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      isFeatured: json['is_featured'] as bool,
      audioUrl: json['audio_url'] as String?,
      videoUrl: json['video_url'] as String?,
      createdAt: json['created_at'] as String,
      tags: (json['tags'] as List<dynamic>?)
          ?.map((e) => TagModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      media: (json['media'] as List<dynamic>?)
          ?.map((e) => MediaModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SpeechModelToJson(SpeechModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'excerpt': instance.excerpt,
      'content': instance.content,
      'location': instance.location,
      'eventType': instance.eventType,
      'speech_date': instance.speechDate,
      'category': instance.category,
      'is_featured': instance.isFeatured,
      'audio_url': instance.audioUrl,
      'video_url': instance.videoUrl,
      'created_at': instance.createdAt,
      'tags': instance.tags,
      'media': instance.media,
    };

CategoryModel _$CategoryModelFromJson(Map<String, dynamic> json) =>
    CategoryModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String?,
      color: json['color'] as String?,
      icon: json['icon'] as String?,
      contentCount: (json['content_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CategoryModelToJson(CategoryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'color': instance.color,
      'icon': instance.icon,
      'content_count': instance.contentCount,
    };

TagModel _$TagModelFromJson(Map<String, dynamic> json) => TagModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$TagModelToJson(TagModel instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

MediaModel _$MediaModelFromJson(Map<String, dynamic> json) => MediaModel(
      id: (json['id'] as num).toInt(),
      url: json['url'] as String,
      type: json['type'] as String,
      title: json['title'] as String?,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$MediaModelToJson(MediaModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'url': instance.url,
      'type': instance.type,
      'title': instance.title,
      'description': instance.description,
    };
