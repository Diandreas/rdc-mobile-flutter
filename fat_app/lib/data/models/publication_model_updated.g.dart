// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'publication_model_updated.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublicationModel _$PublicationModelFromJson(Map<String, dynamic> json) =>
    PublicationModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String?,
      filePath: json['file_path'] as String,
      previewImageUrl: json['preview_image_url'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$PublicationModelToJson(PublicationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'file_path': instance.filePath,
      'preview_image_url': instance.previewImageUrl,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

PublicationResponseModel _$PublicationResponseModelFromJson(
  Map<String, dynamic> json,
) => PublicationResponseModel(
  success: json['success'] as bool,
  message: json['message'] as String,
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => PublicationModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PublicationResponseModelToJson(
  PublicationResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};
