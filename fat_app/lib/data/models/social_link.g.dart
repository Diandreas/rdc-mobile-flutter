// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_link.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocialLink _$SocialLinkFromJson(Map<String, dynamic> json) => SocialLink(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String?,
  url: json['url'] as String,
  actType: json['act_type'] as String?,
  actNumber: json['act_number'] as String?,
  signatureDate: json['signature_date'] as String?,
  isActive: json['is_active'] as bool,
  createdAt: json['created_at'] as String,
  updatedAt: json['updated_at'] as String,
);

Map<String, dynamic> _$SocialLinkToJson(SocialLink instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'url': instance.url,
      'act_type': instance.actType,
      'act_number': instance.actNumber,
      'signature_date': instance.signatureDate,
      'is_active': instance.isActive,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
