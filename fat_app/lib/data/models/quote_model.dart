import 'package:json_annotation/json_annotation.dart';

part 'quote_model.g.dart';

@JsonSerializable()
class QuoteModel {
  final int id;
  final String content;
  final String? context;
  final String? source;
  @JsonKey(name: 'quote_date')
  final String? quoteDate;
  final String? location;
  final Map<String, dynamic>? metadata;
  @JsonKey(name: 'is_featured')
  final bool isFeatured;
  @JsonKey(name: 'is_published')
  final bool isPublished;
  @JsonKey(name: 'shares_count')
  final int? sharesCount;
  @JsonKey(name: 'published_at')
  final String? publishedAt;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  QuoteModel({
    required this.id,
    required this.content,
    this.context,
    this.source,
    this.quoteDate,
    this.location,
    this.metadata,
    required this.isFeatured,
    required this.isPublished,
    this.sharesCount,
    this.publishedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory QuoteModel.fromJson(Map<String, dynamic> json) =>
      _$QuoteModelFromJson(json);

  Map<String, dynamic> toJson() => _$QuoteModelToJson(this);

  String get formattedDate {
    if (quoteDate == null) return '';
    try {
      final date = DateTime.parse(quoteDate!);
      return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    } catch (e) {
      return quoteDate ?? '';
    }
  }

  String get displayAuthor => 'Faustin Archange Touadéra';
}
