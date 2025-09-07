// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quote_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuoteModel _$QuoteModelFromJson(Map<String, dynamic> json) => QuoteModel(
      id: (json['id'] as num).toInt(),
      quote: json['quote'] as String?,
      author: json['author'] as String?,
      context: json['context'] as String?,
      isFeatured: json['is_featured'] as bool,
      createdAt: json['created_at'] as String,
      source: json['source'] as String?,
      date: json['date'] as String?,
    );

Map<String, dynamic> _$QuoteModelToJson(QuoteModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'quote': instance.quote,
      'author': instance.author,
      'context': instance.context,
      'is_featured': instance.isFeatured,
      'created_at': instance.createdAt,
      'source': instance.source,
      'date': instance.date,
    };
