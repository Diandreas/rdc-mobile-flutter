// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_link_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocialLinkModel _$SocialLinkModelFromJson(Map<String, dynamic> json) =>
    SocialLinkModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      platform: json['platform'] as String,
      url: json['url'] as String,
      username: json['username'] as String?,
      icon: json['icon'] as String?,
      color: json['color'] as String?,
      followersCount: (json['followers_count'] as num?)?.toInt(),
      isActive: json['is_active'] as bool,
      sortOrder: (json['sort_order'] as num).toInt(),
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );

Map<String, dynamic> _$SocialLinkModelToJson(SocialLinkModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'platform': instance.platform,
      'url': instance.url,
      'username': instance.username,
      'icon': instance.icon,
      'color': instance.color,
      'followers_count': instance.followersCount,
      'is_active': instance.isActive,
      'sort_order': instance.sortOrder,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

