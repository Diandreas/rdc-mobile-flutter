// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quote_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuoteModel _$QuoteModelFromJson(Map<String, dynamic> json) => QuoteModel(
      id: (json['id'] as num).toInt(),
      content: json['content'] as String,
      context: json['context'] as String?,
      source: json['source'] as String?,
      quoteDate: json['quote_date'] as String?,
      location: json['location'] as String?,
      occasion: json['occasion'] as String?,
      isFeatured: json['is_featured'] as bool,
      isPublished: json['is_published'] as bool,
      viewsCount: (json['views_count'] as num).toInt(),
      sharesCount: (json['shares_count'] as num).toInt(),
      likesCount: (json['likes_count'] as num).toInt(),
      publishedAt: json['published_at'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      tags: (json['tags'] as List<dynamic>?)
          ?.map((e) => TagModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$QuoteModelToJson(QuoteModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content': instance.content,
      'context': instance.context,
      'source': instance.source,
      'quote_date': instance.quoteDate,
      'location': instance.location,
      'occasion': instance.occasion,
      'is_featured': instance.isFeatured,
      'is_published': instance.isPublished,
      'views_count': instance.viewsCount,
      'shares_count': instance.sharesCount,
      'likes_count': instance.likesCount,
      'published_at': instance.publishedAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'tags': instance.tags,
    };

