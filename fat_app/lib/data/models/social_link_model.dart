import 'package:json_annotation/json_annotation.dart';

part 'social_link_model.g.dart';

@JsonSerializable()
class SocialLinkModel {
  final int id;
  final String title;
  final String description;
  final String content;
  @JsonKey(name: 'act_type')
  final String actType;
  @JsonKey(name: 'act_number')
  final String? actNumber;
  @JsonKey(name: 'signature_date')
  final String signatureDate;
  @JsonKey(name: 'signature_location')
  final String signatureLocation;
  @JsonKey(name: 'document_url')
  final String? documentUrl;
  @JsonKey(name: 'is_featured')
  final bool isFeatured;
  @JsonKey(name: 'is_active')
  final bool isActive;
  @JsonKey(name: 'show_in_app')
  final bool showInApp;
  @JsonKey(name: 'sort_order')
  final int sortOrder;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  SocialLinkModel({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.actType,
    this.actNumber,
    required this.signatureDate,
    required this.signatureLocation,
    this.documentUrl,
    this.isFeatured = false,
    this.isActive = true,
    this.showInApp = true,
    this.sortOrder = 0,
    this.createdAt,
    this.updatedAt,
  });

  factory SocialLinkModel.fromJson(Map<String, dynamic> json) =>
      _$SocialLinkModelFromJson(json);

  Map<String, dynamic> toJson() => _$SocialLinkModelToJson(this);

  String get actTypeDisplayName {
    switch (actType) {
      case 'decret':
        return 'Décret';
      case 'arrete':
        return 'Arrêté';
      case 'ordonnance':
        return 'Ordonnance';
      case 'decision':
        return 'Décision';
      case 'circulaire':
        return 'Circulaire';
      case 'autre':
        return 'Autre';
      default:
        return actType.toUpperCase();
    }
  }

  String get displayNumber {
    return actNumber ?? 'N° non spécifié';
  }
}
