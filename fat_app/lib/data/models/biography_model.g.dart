// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'biography_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BiographyModel _$BiographyModelFromJson(Map<String, dynamic> json) =>
    BiographyModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      birthDate: json['birth_date'] as String?,
      birthPlace: json['birth_place'] as String?,
      isFeatured: json['is_featured'] as bool,
      createdAt: json['created_at'] as String,
      photoUrl: json['photoUrl'] as String?,
      education: json['education'] as String?,
      career: json['career'] as String?,
      achievements: (json['achievements'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$BiographyModelToJson(BiographyModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'title': instance.title,
      'content': instance.content,
      'birth_date': instance.birthDate,
      'birth_place': instance.birthPlace,
      'is_featured': instance.isFeatured,
      'created_at': instance.createdAt,
      'photoUrl': instance.photoUrl,
      'education': instance.education,
      'career': instance.career,
      'achievements': instance.achievements,
    };
