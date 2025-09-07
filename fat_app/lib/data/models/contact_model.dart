import 'package:json_annotation/json_annotation.dart';

part 'contact_model.g.dart';

@JsonSerializable()
class ContactModel {
  final String name;
  final String email;
  final String? phone;
  final String subject;
  final String message;
  final String? city;
  final String? country;

  ContactModel({
    required this.name,
    required this.email,
    this.phone,
    required this.subject,
    required this.message,
    this.city,
    this.country,
  });

  factory ContactModel.fromJson(Map<String, dynamic> json) =>
      _$ContactModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContactModelToJson(this);
}

@JsonSerializable()
class ContactResponseModel {
  final bool success;
  final String message;
  final ContactDataModel? data;

  ContactResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory ContactResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ContactResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContactResponseModelToJson(this);
}

@JsonSerializable()
class ContactDataModel {
  final int id;
  final String reference;

  ContactDataModel({
    required this.id,
    required this.reference,
  });

  factory ContactDataModel.fromJson(Map<String, dynamic> json) =>
      _$ContactDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContactDataModelToJson(this);
}
