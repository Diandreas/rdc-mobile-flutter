// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactResponseModel _$ContactResponseModelFromJson(
        Map<String, dynamic> json) =>
    ContactResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      referenceId: json['referenceId'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$ContactResponseModelToJson(
        ContactResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'referenceId': instance.referenceId,
      'timestamp': instance.timestamp.toIso8601String(),
    };
