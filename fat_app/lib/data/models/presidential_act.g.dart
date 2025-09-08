// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presidential_act.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PresidentialAct _$PresidentialActFromJson(Map<String, dynamic> json) =>
    PresidentialAct(
      id: json['id'] as String,
      title: json['title'] as String,
      date: json['date'] as String,
      content: json['content'] as String,
      category: json['category'] as String,
      status: json['status'] as String,
      documentUrl: json['documentUrl'] as String?,
    );

Map<String, dynamic> _$PresidentialActToJson(PresidentialAct instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'date': instance.date,
      'content': instance.content,
      'category': instance.category,
      'status': instance.status,
      'documentUrl': instance.documentUrl,
    };
