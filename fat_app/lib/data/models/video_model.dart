import 'package:json_annotation/json_annotation.dart';
import 'category_model.dart';

part 'video_model.g.dart';

@JsonSerializable()
class VideoModel {
  final int id;
  final String title;
  final String slug;
  final String? description;
  @JsonKey(name: 'video_url')
  final String? videoUrl;
  @JsonKey(name: 'youtube_id')
  final String? youtubeId;
  @JsonKey(name: 'vimeo_id')
  final String? vimeoId;
  final int? duration;
  @JsonKey(name: 'formatted_duration')
  final String? formattedDuration;
  final String? quality;
  final String? resolution;
  @JsonKey(name: 'file_size')
  final String? fileSize;
  @JsonKey(name: 'is_featured')
  final bool isFeatured;
  @JsonKey(name: 'is_published')
  final bool isPublished;
  @JsonKey(name: 'views_count')
  final int viewsCount;
  @JsonKey(name: 'shares_count')
  final int sharesCount;
  @JsonKey(name: 'likes_count')
  final int likesCount;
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
  @JsonKey(name: 'thumbnail_medium')
  final String? thumbnailMedium;
  @JsonKey(name: 'thumbnail_large')
  final String? thumbnailLarge;

  VideoModel({
    required this.id,
    required this.title,
    required this.slug,
    this.description,
    this.videoUrl,
    this.youtubeId,
    this.vimeoId,
    this.duration,
    this.formattedDuration,
    this.quality,
    this.resolution,
    this.fileSize,
    required this.isFeatured,
    required this.isPublished,
    required this.viewsCount,
    required this.sharesCount,
    required this.likesCount,
    this.publishedAt,
    required this.createdAt,
    required this.updatedAt,
    this.category,
    this.tags,
    this.thumbnail,
    this.thumbnailThumb,
    this.thumbnailMedium,
    this.thumbnailLarge,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) =>
      _$VideoModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$VideoModelToJson(this);

  DateTime? get publishedDateTime {
    if (publishedAt == null) return null;
    return DateTime.tryParse(publishedAt!);
  }

  String get shareText {
    return 'Vidéo: $title\n\nRegardez la vidéo complète sur l\'application officielle du Président Faustin Archange Touadéra';
  }

  bool get isYouTubeVideo => youtubeId != null && youtubeId!.isNotEmpty;
  bool get isVimeoVideo => vimeoId != null && vimeoId!.isNotEmpty;
  bool get isDirectVideo => videoUrl != null && videoUrl!.isNotEmpty;
}
