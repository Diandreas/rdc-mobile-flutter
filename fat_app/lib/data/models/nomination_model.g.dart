// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nomination_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NominationModel _$NominationModelFromJson(Map<String, dynamic> json) =>
    NominationModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      nomineeFullName: json['nomineeFullName'] as String,
      nomineePreviousPosition: json['nomineePreviousPosition'] as String?,
      newPosition: json['newPosition'] as String,
      institution: json['institution'] as String,
      department: json['department'] as String,
      nominationDate: DateTime.parse(json['nominationDate'] as String),
      effectiveDate: json['effectiveDate'] == null
          ? null
          : DateTime.parse(json['effectiveDate'] as String),
      status: json['status'] as String,
      reason: json['reason'] as String?,
      biography: json['biography'] as String?,
      qualifications: json['qualifications'] as String?,
      photo: json['photo'] as String?,
      nominationNumber: json['nominationNumber'] as String,
      predecessorName: json['predecessorName'] as String?,
      additionalInfo: json['additionalInfo'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$NominationModelToJson(NominationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'nomineeFullName': instance.nomineeFullName,
      'nomineePreviousPosition': instance.nomineePreviousPosition,
      'newPosition': instance.newPosition,
      'institution': instance.institution,
      'department': instance.department,
      'nominationDate': instance.nominationDate.toIso8601String(),
      'effectiveDate': instance.effectiveDate?.toIso8601String(),
      'status': instance.status,
      'reason': instance.reason,
      'biography': instance.biography,
      'qualifications': instance.qualifications,
      'photo': instance.photo,
      'nominationNumber': instance.nominationNumber,
      'predecessorName': instance.predecessorName,
      'additionalInfo': instance.additionalInfo,
    };
