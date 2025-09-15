// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhotoModel _$PhotoModelFromJson(Map<String, dynamic> json) => PhotoModel(
  id: (json['id'] as num).toInt(),
  title: (json['title'] as String?) ?? '',
  description: (json['description'] as String?) ?? '',
  imageUrl: (json['image_url'] as String?) ?? '',
  category: json['category'] == null
      ? null
      : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
  isFeatured: (json['is_featured'] as bool?) ?? false,
  publishedAt: json['published_at'] as String?,
  createdAt: (json['created_at'] as String?) ?? '',
  thumbnailUrl: json['thumbnail_url'] as String?,
  author: json['author'] as String?,
  location: json['location'] as String?,
  date: json['date'] as String?,
);

Map<String, dynamic> _$PhotoModelToJson(PhotoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'image_url': instance.imageUrl,
      'category': instance.category,
      'is_featured': instance.isFeatured,
      'published_at': instance.publishedAt,
      'created_at': instance.createdAt,
      'thumbnail_url': instance.thumbnailUrl,
      'author': instance.author,
      'location': instance.location,
      'date': instance.date,
    };
