// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_link_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocialLinkModel _$SocialLinkModelFromJson(Map<String, dynamic> json) =>
    SocialLinkModel(
      id: (json['id'] as num).toInt(),
      platform: json['platform'] as String,
      url: json['url'] as String,
      icon: json['icon'] as String,
      isActive: json['is_active'] as bool,
      order: (json['order'] as num).toInt(),
    );

Map<String, dynamic> _$SocialLinkModelToJson(SocialLinkModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'platform': instance.platform,
      'url': instance.url,
      'icon': instance.icon,
      'is_active': instance.isActive,
      'order': instance.order,
    };
