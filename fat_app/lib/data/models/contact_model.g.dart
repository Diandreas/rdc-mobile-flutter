// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactModel _$ContactModelFromJson(Map<String, dynamic> json) => ContactModel(
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String?,
      subject: json['subject'] as String,
      message: json['message'] as String,
      city: json['city'] as String?,
      country: json['country'] as String?,
    );

Map<String, dynamic> _$ContactModelToJson(ContactModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'subject': instance.subject,
      'message': instance.message,
      'city': instance.city,
      'country': instance.country,
    };

ContactResponseModel _$ContactResponseModelFromJson(
        Map<String, dynamic> json) =>
    ContactResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : ContactDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ContactResponseModelToJson(
        ContactResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

ContactDataModel _$ContactDataModelFromJson(Map<String, dynamic> json) =>
    ContactDataModel(
      id: (json['id'] as num).toInt(),
      reference: json['reference'] as String,
    );

Map<String, dynamic> _$ContactDataModelToJson(ContactDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reference': instance.reference,
    };
