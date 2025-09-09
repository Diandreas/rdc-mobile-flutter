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
  metadata: json['metadata'] as Map<String, dynamic>?,
  isFeatured: json['is_featured'] as bool,
  isPublished: json['is_published'] as bool,
  sharesCount: (json['shares_count'] as num?)?.toInt(),
  publishedAt: json['published_at'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$QuoteModelToJson(QuoteModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content': instance.content,
      'context': instance.context,
      'source': instance.source,
      'quote_date': instance.quoteDate,
      'location': instance.location,
      'metadata': instance.metadata,
      'is_featured': instance.isFeatured,
      'is_published': instance.isPublished,
      'shares_count': instance.sharesCount,
      'published_at': instance.publishedAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
