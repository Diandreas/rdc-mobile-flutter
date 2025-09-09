// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_link_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocialLinkModel _$SocialLinkModelFromJson(Map<String, dynamic> json) =>
    SocialLinkModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String,
      content: json['content'] as String,
      actType: json['act_type'] as String,
      actNumber: json['act_number'] as String?,
      signatureDate: json['signature_date'] as String,
      signatureLocation: json['signature_location'] as String,
      documentUrl: json['document_url'] as String?,
      isFeatured: json['is_featured'] as bool? ?? false,
      isActive: json['is_active'] as bool? ?? true,
      showInApp: json['show_in_app'] as bool? ?? true,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$SocialLinkModelToJson(SocialLinkModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'content': instance.content,
      'act_type': instance.actType,
      'act_number': instance.actNumber,
      'signature_date': instance.signatureDate,
      'signature_location': instance.signatureLocation,
      'document_url': instance.documentUrl,
      'is_featured': instance.isFeatured,
      'is_active': instance.isActive,
      'show_in_app': instance.showInApp,
      'sort_order': instance.sortOrder,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
