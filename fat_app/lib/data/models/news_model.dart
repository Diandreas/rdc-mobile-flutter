import 'package:json_annotation/json_annotation.dart';
import 'category_model.dart';

part 'news_model.g.dart';

@JsonSerializable()
class NewsModel {
  final int id;
  final String title;
  final String slug;
  final String? excerpt;
  final String content;
  final String? type;
  final String? priority;
  @JsonKey(name: 'is_urgent')
  final bool isUrgent;
  @JsonKey(name: 'is_featured')
  final bool isFeatured;
  @JsonKey(name: 'is_published')
  final bool isPublished;
  @JsonKey(name: 'views_count')
  final int viewsCount;
  @JsonKey(name: 'shares_count')
  final int sharesCount;
  @JsonKey(name: 'published_at')
  final String? publishedAt;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;
  final CategoryModel? category;
  final List<TagModel>? tags;
  final String? thumbnail;
  @JsonKey(name: 'thumbnail_thumb')
  final String? thumbnailThumb;
  final List<MediaModel>? media;
  final String? author;
  final String? source;
  @JsonKey(name: 'external_url')
  final String? externalUrl;

  NewsModel({
    required this.id,
    required this.title,
    required this.slug,
    this.excerpt,
    required this.content,
    this.type,
    this.priority,
    required this.isUrgent,
    required this.isFeatured,
    required this.isPublished,
    required this.viewsCount,
    required this.sharesCount,
    this.publishedAt,
    required this.createdAt,
    required this.updatedAt,
    this.category,
    this.tags,
    this.thumbnail,
    this.thumbnailThumb,
    this.media,
    this.author,
    this.source,
    this.externalUrl,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) =>
      _$NewsModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$NewsModelToJson(this);

  DateTime? get publishedDateTime {
    if (publishedAt == null) return null;
    return DateTime.tryParse(publishedAt!);
  }

  String get shareText {
    return 'Actualité: $title\n\nLisez l\'article complet sur l\'application officielle du Président Faustin Archange Touadéra';
  }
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
