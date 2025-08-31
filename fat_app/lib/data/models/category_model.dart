import 'package:json_annotation/json_annotation.dart';

part 'category_model.g.dart';

@JsonSerializable()
class CategoryModel {
  final int id;
  final String name;
  final String slug;
  final String? description;
  final String? color;
  final String? icon;
  @JsonKey(name: 'content_type')
  final String? contentType;
  @JsonKey(name: 'is_active')
  final bool isActive;
  @JsonKey(name: 'sort_order')
  final int? sortOrder;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;

  CategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    this.color,
    this.icon,
    this.contentType,
    required this.isActive,
    this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}

@JsonSerializable()
class TagModel {
  final int id;
  final String name;
  final String slug;
  final String? color;
  @JsonKey(name: 'usage_count')
  final int usageCount;
  @JsonKey(name: 'created_at')
  final String createdAt;

  TagModel({
    required this.id,
    required this.name,
    required this.slug,
    this.color,
    required this.usageCount,
    required this.createdAt,
  });

  factory TagModel.fromJson(Map<String, dynamic> json) =>
      _$TagModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$TagModelToJson(this);
}
