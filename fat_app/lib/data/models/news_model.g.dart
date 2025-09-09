// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'news_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewsModel _$NewsModelFromJson(Map<String, dynamic> json) => NewsModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      excerpt: json['excerpt'] as String,
      content: json['content'] as String,
      category:
          CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      isFeatured: json['is_featured'] as bool,
      publishedAt: json['published_at'] as String,
      createdAt: json['created_at'] as String,
      imageUrl: json['imageUrl'] as String?,
      author: json['author'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      viewsCount: (json['viewsCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$NewsModelToJson(NewsModel instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'excerpt': instance.excerpt,
      'content': instance.content,
      'category': instance.category,
      'is_featured': instance.isFeatured,
      'published_at': instance.publishedAt,
      'created_at': instance.createdAt,
      'imageUrl': instance.imageUrl,
      'author': instance.author,
      'tags': instance.tags,
      'viewsCount': instance.viewsCount,
    };

MediaModel _$MediaModelFromJson(Map<String, dynamic> json) => MediaModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      url: json['url'] as String,
      mimeType: json['mime_type'] as String,
      type: json['type'] as String,
      caption: json['caption'] as String?,
      width: (json['width'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
      size: json['size'] as String?,
    );

Map<String, dynamic> _$MediaModelToJson(MediaModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'url': instance.url,
      'mime_type': instance.mimeType,
      'type': instance.type,
      'caption': instance.caption,
      'width': instance.width,
      'height': instance.height,
      'size': instance.size,
    };
