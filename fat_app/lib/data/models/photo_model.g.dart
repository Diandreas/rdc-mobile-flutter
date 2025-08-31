// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhotoModel _$PhotoModelFromJson(Map<String, dynamic> json) => PhotoModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      slug: json['slug'] as String,
      caption: json['caption'] as String?,
      description: json['description'] as String?,
      imageUrl: json['image_url'] as String,
      imageThumb: json['image_thumb'] as String?,
      imageMedium: json['image_medium'] as String?,
      imageLarge: json['image_large'] as String?,
      width: (json['width'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
      fileSize: json['file_size'] as String?,
      takenAt: json['taken_at'] as String?,
      location: json['location'] as String?,
      photographer: json['photographer'] as String?,
      cameraInfo: json['camera_info'] as Map<String, dynamic>?,
      isFeatured: json['is_featured'] as bool,
      isPublished: json['is_published'] as bool,
      viewsCount: (json['views_count'] as num).toInt(),
      sharesCount: (json['shares_count'] as num).toInt(),
      likesCount: (json['likes_count'] as num).toInt(),
      downloadsCount: (json['downloads_count'] as num).toInt(),
      publishedAt: json['published_at'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      category: json['category'] == null
          ? null
          : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      tags: (json['tags'] as List<dynamic>?)
          ?.map((e) => TagModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PhotoModelToJson(PhotoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'slug': instance.slug,
      'caption': instance.caption,
      'description': instance.description,
      'image_url': instance.imageUrl,
      'image_thumb': instance.imageThumb,
      'image_medium': instance.imageMedium,
      'image_large': instance.imageLarge,
      'width': instance.width,
      'height': instance.height,
      'file_size': instance.fileSize,
      'taken_at': instance.takenAt,
      'location': instance.location,
      'photographer': instance.photographer,
      'camera_info': instance.cameraInfo,
      'is_featured': instance.isFeatured,
      'is_published': instance.isPublished,
      'views_count': instance.viewsCount,
      'shares_count': instance.sharesCount,
      'likes_count': instance.likesCount,
      'downloads_count': instance.downloadsCount,
      'published_at': instance.publishedAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'category': instance.category,
      'tags': instance.tags,
    };

