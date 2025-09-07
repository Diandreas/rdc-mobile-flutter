import 'package:json_annotation/json_annotation.dart';

part 'biography_model.g.dart';

@JsonSerializable()
class BiographyModel {
  final int id;
  final String name;
  final String title;
  final String content;
  @JsonKey(name: 'birth_date')
  final String? birthDate;
  @JsonKey(name: 'birth_place')
  final String? birthPlace;
  @JsonKey(name: 'is_featured')
  final bool isFeatured;
  @JsonKey(name: 'created_at')
  final String createdAt;
  final String? photoUrl;
  final String? education;
  final String? career;
  final List<String>? achievements;

  BiographyModel({
    required this.id,
    required this.name,
    required this.title,
    required this.content,
    this.birthDate,
    this.birthPlace,
    required this.isFeatured,
    required this.createdAt,
    this.photoUrl,
    this.education,
    this.career,
    this.achievements,
  });

  factory BiographyModel.fromJson(Map<String, dynamic> json) =>
      _$BiographyModelFromJson(json);

  Map<String, dynamic> toJson() => _$BiographyModelToJson(this);
}
