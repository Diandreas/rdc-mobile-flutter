// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presidential_act.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PresidentialAct _$PresidentialActFromJson(Map<String, dynamic> json) =>
    PresidentialAct(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      documentUrl: json['documentUrl'] as String,
      content: json['content'] as String,
      actType: json['actType'] as String,
      actNumber: json['actNumber'] as String,
      signatureDate: DateTime.parse(json['signatureDate'] as String),
      signatureLocation: json['signatureLocation'] as String,
      isFeatured: json['isFeatured'] as bool,
      isActive: json['isActive'] as bool,
      showInApp: json['showInApp'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$PresidentialActToJson(PresidentialAct instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'documentUrl': instance.documentUrl,
      'content': instance.content,
      'actType': instance.actType,
      'actNumber': instance.actNumber,
      'signatureDate': instance.signatureDate.toIso8601String(),
      'signatureLocation': instance.signatureLocation,
      'isFeatured': instance.isFeatured,
      'isActive': instance.isActive,
      'showInApp': instance.showInApp,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
