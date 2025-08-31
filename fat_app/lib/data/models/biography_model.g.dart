// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'biography_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BiographyModel _$BiographyModelFromJson(Map<String, dynamic> json) =>
    BiographyModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      slug: json['slug'] as String,
      content: json['content'] as String,
      period: json['period'] as String?,
      startDate: json['start_date'] as String?,
      endDate: json['end_date'] as String?,
      position: json['position'] as String?,
      institution: json['institution'] as String?,
      location: json['location'] as String?,
      type: json['type'] as String?,
      sortOrder: (json['sort_order'] as num).toInt(),
      isMilestone: json['is_milestone'] as bool,
      isPublished: json['is_published'] as bool,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      images:
          (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$BiographyModelToJson(BiographyModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'slug': instance.slug,
      'content': instance.content,
      'period': instance.period,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'position': instance.position,
      'institution': instance.institution,
      'location': instance.location,
      'type': instance.type,
      'sort_order': instance.sortOrder,
      'is_milestone': instance.isMilestone,
      'is_published': instance.isPublished,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'images': instance.images,
      'metadata': instance.metadata,
    };

