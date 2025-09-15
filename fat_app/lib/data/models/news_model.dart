import 'package:json_annotation/json_annotation.dart';
import 'category_model.dart';

part 'news_model.g.dart';

@JsonSerializable()
class NewsModel {
  final int id;
  final String title;
  final String excerpt;
  final String content;
  final CategoryModel category;
  @JsonKey(name: 'is_featured')
  final bool isFeatured;
  @JsonKey(name: 'published_at')
  final String publishedAt;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'image_url')
  final String? imageUrl;
  final String? author;
  final List<String>? tags;
  final int? viewsCount;

  NewsModel({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.content,
    required this.category,
    required this.isFeatured,
    required this.publishedAt,
    required this.createdAt,
    this.imageUrl,
    this.author,
    this.tags,
    this.viewsCount,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) =>
      _$NewsModelFromJson(json);

  Map<String, dynamic> toJson() => _$NewsModelToJson(this);
}

@JsonSerializable()
class MediaModel {
  final int id;
  final String name;
  final String url;
  @JsonKey(name: 'mime_type')
  final String mimeType;
  final String type; // image, video, audio, document
  final String? caption;
  final int? width;
  final int? height;
  final String? size;

  MediaModel({
    required this.id,
    required this.name,
    required this.url,
    required this.mimeType,
    required this.type,
    this.caption,
    this.width,
    this.height,
    this.size,
  });

  factory MediaModel.fromJson(Map<String, dynamic> json) =>
      _$MediaModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$MediaModelToJson(this);
}
