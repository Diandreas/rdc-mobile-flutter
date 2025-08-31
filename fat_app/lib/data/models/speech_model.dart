import 'package:json_annotation/json_annotation.dart';
import 'category_model.dart';

part 'speech_model.g.dart';

@JsonSerializable()
class SpeechModel {
  final int id;
  final String title;
  final String slug;
  final String? excerpt;
  final String content;
  final String? location;
  @JsonKey(name: 'event_type')
  final String? eventType;
  @JsonKey(name: 'speech_date')
  final String speechDate;
  @JsonKey(name: 'speech_time')
  final String? speechTime;
  @JsonKey(name: 'audio_url')
  final String? audioUrl;
  @JsonKey(name: 'video_url')
  final String? videoUrl;
  @JsonKey(name: 'youtube_id')
  final String? youtubeId;
  final int? duration;
  @JsonKey(name: 'formatted_duration')
  final String? formattedDuration;
  final Map<String, dynamic>? metadata;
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
  final List<DocumentModel>? documents;

  SpeechModel({
    required this.id,
    required this.title,
    required this.slug,
    this.excerpt,
    required this.content,
    this.location,
    this.eventType,
    required this.speechDate,
    this.speechTime,
    this.audioUrl,
    this.videoUrl,
    this.youtubeId,
    this.duration,
    this.formattedDuration,
    this.metadata,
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
    this.documents,
  });

  factory SpeechModel.fromJson(Map<String, dynamic> json) =>
      _$SpeechModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$SpeechModelToJson(this);

  DateTime get speechDateTime {
    return DateTime.parse(speechDate);
  }

  String get shareText {
    return 'Discours: $title\n\nÉcoutez le discours complet sur l\'application officielle du Président Faustin Archange Touadéra';
  }
}

@JsonSerializable()
class DocumentModel {
  final int id;
  final String name;
  final String url;
  @JsonKey(name: 'mime_type')
  final String mimeType;
  final String size;

  DocumentModel({
    required this.id,
    required this.name,
    required this.url,
    required this.mimeType,
    required this.size,
  });

  factory DocumentModel.fromJson(Map<String, dynamic> json) =>
      _$DocumentModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$DocumentModelToJson(this);
}
