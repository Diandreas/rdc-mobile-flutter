// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presidential_act_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PresidentialActModel _$PresidentialActModelFromJson(
        Map<String, dynamic> json) =>
    PresidentialActModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      content: json['content'] as String,
      type: json['type'] as String,
      category: json['category'] as String,
      number: json['number'] as String,
      datePublished: DateTime.parse(json['datePublished'] as String),
      dateEffective: json['dateEffective'] == null
          ? null
          : DateTime.parse(json['dateEffective'] as String),
      status: json['status'] as String,
      summary: json['summary'] as String?,
      officialJournalRef: json['officialJournalRef'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      relatedActIds: (json['relatedActIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$PresidentialActModelToJson(
        PresidentialActModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'content': instance.content,
      'type': instance.type,
      'category': instance.category,
      'number': instance.number,
      'datePublished': instance.datePublished.toIso8601String(),
      'dateEffective': instance.dateEffective?.toIso8601String(),
      'status': instance.status,
      'summary': instance.summary,
      'officialJournalRef': instance.officialJournalRef,
      'tags': instance.tags,
      'relatedActIds': instance.relatedActIds,
      'metadata': instance.metadata,
    };
