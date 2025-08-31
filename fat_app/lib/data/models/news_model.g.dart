// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'news_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewsModel _$NewsModelFromJson(Map<String, dynamic> json) => NewsModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      slug: json['slug'] as String,
      excerpt: json['excerpt'] as String?,
      content: json['content'] as String,
      type: json['type'] as String?,
      priority: json['priority'] as String?,
      isUrgent: json['is_urgent'] as bool,
      isFeatured: json['is_featured'] as bool,
      isPublished: json['is_published'] as bool,
      viewsCount: (json['views_count'] as num).toInt(),
      sharesCount: (json['shares_count'] as num).toInt(),
      publishedAt: json['published_at'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      category: json['category'] == null
          ? null
          : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      tags: (json['tags'] as List<dynamic>?)
          ?.map((e) => TagModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      thumbnail: json['thumbnail'] as String?,
      thumbnailThumb: json['thumbnail_thumb'] as String?,
      media: (json['media'] as List<dynamic>?)
          ?.map((e) => MediaModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      author: json['author'] as String?,
      source: json['source'] as String?,
      externalUrl: json['external_url'] as String?,
    );

Map<String, dynamic> _$NewsModelToJson(NewsModel instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'slug': instance.slug,
      'excerpt': instance.excerpt,
      'content': instance.content,
      'type': instance.type,
      'priority': instance.priority,
      'is_urgent': instance.isUrgent,
      'is_featured': instance.isFeatured,
      'is_published': instance.isPublished,
      'views_count': instance.viewsCount,
      'shares_count': instance.sharesCount,
      'published_at': instance.publishedAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'category': instance.category,
      'tags': instance.tags,
      'thumbnail': instance.thumbnail,
      'thumbnail_thumb': instance.thumbnailThumb,
      'media': instance.media,
      'author': instance.author,
      'source': instance.source,
      'external_url': instance.externalUrl,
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

