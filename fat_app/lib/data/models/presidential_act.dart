import 'package:json_annotation/json_annotation.dart';

part 'presidential_act.g.dart';

class PresidentialAct {
  final String id;
  final String title;
  final String? description;
  final String documentUrl;
  final String content;
  final String actType;
  final String actNumber;
  final DateTime signatureDate;
  final String signatureLocation;
  final bool isFeatured;
  final bool isActive;
  final bool showInApp;
  final DateTime createdAt;
  final DateTime updatedAt;

  PresidentialAct({
    required this.id,
    required this.title,
    this.description,
    required this.documentUrl,
    required this.content,
    required this.actType,
    required this.actNumber,
    required this.signatureDate,
    required this.signatureLocation,
    required this.isFeatured,
    required this.isActive,
    required this.showInApp,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PresidentialAct.fromJson(Map<String, dynamic> json) =>
      _$PresidentialActFromJson(json);

  Map<String, dynamic> toJson() => _$PresidentialActToJson(this);
}
