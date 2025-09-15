import 'package:json_annotation/json_annotation.dart';
import 'category_model.dart';

part 'photo_model.g.dart';

@JsonSerializable()
class PhotoModel {
  final int id;
  final String title;
  @JsonKey(defaultValue: '')
  final String description;
  @JsonKey(name: 'image_url', defaultValue: '')
  final String imageUrl;
  final CategoryModel? category;
  @JsonKey(name: 'is_featured')
  final bool isFeatured;
  @JsonKey(name: 'published_at')
  final String? publishedAt;
  @JsonKey(name: 'created_at', defaultValue: '')
  final String createdAt;
  @JsonKey(name: 'thumbnail_url')
  final String? thumbnailUrl;
  final String? author;
  final String? location;
  final String? date;

  PhotoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    this.category,
    required this.isFeatured,
    this.publishedAt,
    required this.createdAt,
    this.thumbnailUrl,
    this.author,
    this.location,
    this.date,
  });

  factory PhotoModel.fromJson(Map<String, dynamic> json) =>
      _$PhotoModelFromJson(json);

  Map<String, dynamic> toJson() => _$PhotoModelToJson(this);
}
