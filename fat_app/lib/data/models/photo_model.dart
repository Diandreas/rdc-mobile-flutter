import 'package:json_annotation/json_annotation.dart';
import 'category_model.dart';

part 'photo_model.g.dart';

@JsonSerializable()
class PhotoModel {
  final int id;
  final String title;
  final String slug;
  final String? caption;
  final String? description;
  @JsonKey(name: 'image_url')
  final String imageUrl;
  @JsonKey(name: 'image_thumb')
  final String? imageThumb;
  @JsonKey(name: 'image_medium')
  final String? imageMedium;
  @JsonKey(name: 'image_large')
  final String? imageLarge;
  final int? width;
  final int? height;
  @JsonKey(name: 'file_size')
  final String? fileSize;
  @JsonKey(name: 'taken_at')
  final String? takenAt;
  final String? location;
  final String? photographer;
  @JsonKey(name: 'camera_info')
  final Map<String, dynamic>? cameraInfo;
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
  @JsonKey(name: 'downloads_count')
  final int downloadsCount;
  @JsonKey(name: 'published_at')
  final String? publishedAt;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;
  final CategoryModel? category;
  final List<TagModel>? tags;

  PhotoModel({
    required this.id,
    required this.title,
    required this.slug,
    this.caption,
    this.description,
    required this.imageUrl,
    this.imageThumb,
    this.imageMedium,
    this.imageLarge,
    this.width,
    this.height,
    this.fileSize,
    this.takenAt,
    this.location,
    this.photographer,
    this.cameraInfo,
    required this.isFeatured,
    required this.isPublished,
    required this.viewsCount,
    required this.sharesCount,
    required this.likesCount,
    required this.downloadsCount,
    this.publishedAt,
    required this.createdAt,
    required this.updatedAt,
    this.category,
    this.tags,
  });

  factory PhotoModel.fromJson(Map<String, dynamic> json) =>
      _$PhotoModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$PhotoModelToJson(this);

  DateTime? get takenDateTime {
    if (takenAt == null) return null;
    return DateTime.tryParse(takenAt!);
  }

  DateTime? get publishedDateTime {
    if (publishedAt == null) return null;
    return DateTime.tryParse(publishedAt!);
  }

  String get shareText {
    return 'Photo: $title\n\nDécouvrez plus de photos sur l\'application officielle du Président Faustin Archange Touadéra';
  }

  String get bestQualityImage {
    return imageLarge ?? imageMedium ?? imageUrl;
  }

  String get thumbnailImage {
    return imageThumb ?? imageMedium ?? imageUrl;
  }
}
