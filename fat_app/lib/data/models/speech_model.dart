import 'package:json_annotation/json_annotation.dart';
import 'category_model.dart';
import 'media_model.dart';

part 'speech_model.g.dart';

@JsonSerializable()
class SpeechModel {
  final int id;
  final String title;
  final String? excerpt;
  final String content;
  final String? location;
  final String? eventType;
  @JsonKey(name: 'speech_date')
  final String speechDate;
  final CategoryModel category;
  @JsonKey(name: 'is_featured')
  final bool isFeatured;
  @JsonKey(name: 'audio_url')
  final String? audioUrl;
  @JsonKey(name: 'video_url')
  final String? videoUrl;
  @JsonKey(name: 'created_at')
  final String createdAt;
  final List<TagModel>? tags;
  final List<MediaModel>? media;

  SpeechModel({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.content,
    required this.location,
    required this.eventType,
    required this.speechDate,
    required this.category,
    required this.isFeatured,
    this.audioUrl,
    this.videoUrl,
    required this.createdAt,
    this.tags,
    this.media,
  });

  factory SpeechModel.fromJson(Map<String, dynamic> json) =>
      _$SpeechModelFromJson(json);

  Map<String, dynamic> toJson() => _$SpeechModelToJson(this);
}

@JsonSerializable()
class CategoryModel {
  final int id;
  final String name;
  final String? description;
  final String? color;
  final String? icon;
  @JsonKey(name: 'content_count')
  final int? contentCount;

  CategoryModel({
    required this.id,
    required this.name,
    this.description,
    this.color,
    this.icon,
    this.contentCount,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}

@JsonSerializable()
class TagModel {
  final int id;
  final String name;

  TagModel({
    required this.id,
    required this.name,
  });

  factory TagModel.fromJson(Map<String, dynamic> json) =>
      _$TagModelFromJson(json);

  Map<String, dynamic> toJson() => _$TagModelToJson(this);
}

@JsonSerializable()
class MediaModel {
  final int id;
  final String url;
  final String type;
  final String? title;
  final String? description;

  MediaModel({
    required this.id,
    required this.url,
    required this.type,
    this.title,
    this.description,
  });

  factory MediaModel.fromJson(Map<String, dynamic> json) =>
      _$MediaModelFromJson(json);

  Map<String, dynamic> toJson() => _$MediaModelToJson(this);
}
