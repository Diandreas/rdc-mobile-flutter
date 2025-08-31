import 'package:json_annotation/json_annotation.dart';
import 'category_model.dart';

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
  final String? occasion;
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
  @JsonKey(name: 'published_at')
  final String? publishedAt;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;
  final List<TagModel>? tags;

  QuoteModel({
    required this.id,
    required this.content,
    this.context,
    this.source,
    this.quoteDate,
    this.location,
    this.occasion,
    required this.isFeatured,
    required this.isPublished,
    required this.viewsCount,
    required this.sharesCount,
    required this.likesCount,
    this.publishedAt,
    required this.createdAt,
    required this.updatedAt,
    this.tags,
  });

  factory QuoteModel.fromJson(Map<String, dynamic> json) =>
      _$QuoteModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$QuoteModelToJson(this);

  DateTime? get quoteDateTime {
    if (quoteDate == null) return null;
    return DateTime.tryParse(quoteDate!);
  }

  DateTime? get publishedDateTime {
    if (publishedAt == null) return null;
    return DateTime.tryParse(publishedAt!);
  }

  String get shareText {
    String text = '"$content"';
    if (context != null) {
      text += '\n\n$context';
    }
    text += '\n\n- Président Faustin Archange Touadéra';
    if (location != null) {
      text += ', $location';
    }
    return text;
  }
}
