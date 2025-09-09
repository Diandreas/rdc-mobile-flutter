import 'package:json_annotation/json_annotation.dart';
import 'category_model.dart';

part 'video_model.g.dart';

@JsonSerializable()
class VideoModel {
  final int id;
  final String title;
  final String description;
  @JsonKey(name: 'video_url')
  final String url;
  @JsonKey(name: 'youtube_id')
  final String? youtubeId;
  final int? duration;
  final CategoryModel? category;
  @JsonKey(name: 'is_featured')
  final bool isFeatured;
  @JsonKey(name: 'published_at')
  final String? publishedAt;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'thumbnail_url')
  final String? thumbnailUrl;
  final String? author;
  @JsonKey(name: 'views_count')
  final int? viewsCount;
  final String? quality;
  final String? location;
  @JsonKey(name: 'event_type')
  final String? eventType;
  @JsonKey(name: 'recorded_date')
  final String? recordedDate;
  @JsonKey(name: 'is_published')
  final bool? isPublished;
  @JsonKey(name: 'shares_count')
  final int? sharesCount;
  final String? slug;

  VideoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.url,
    this.youtubeId,
    this.duration,
    this.category,
    required this.isFeatured,
    this.publishedAt,
    required this.createdAt,
    this.thumbnailUrl,
    this.author,
    this.viewsCount,
    this.quality,
    this.location,
    this.eventType,
    this.recordedDate,
    this.isPublished,
    this.sharesCount,
    this.slug,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) =>
      _$VideoModelFromJson(json);

  Map<String, dynamic> toJson() => _$VideoModelToJson(this);

  String get formattedDuration {
    if (duration == null) return '';
    final minutes = duration! ~/ 60;
    final seconds = duration! % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}
