import 'package:json_annotation/json_annotation.dart';

part 'quote_model.g.dart';

@JsonSerializable()
class QuoteModel {
  final int id;
  final String? quote;
  final String? author;
  final String? context;
  @JsonKey(name: 'is_featured')
  final bool isFeatured;
  @JsonKey(name: 'created_at')
  final String createdAt;
  final String? source;
  final String? date;

  QuoteModel({
    required this.id,
    this.quote,
    this.author,
    this.context,
    required this.isFeatured,
    required this.createdAt,
    this.source,
    this.date,
  });

  factory QuoteModel.fromJson(Map<String, dynamic> json) =>
      _$QuoteModelFromJson(json);

  Map<String, dynamic> toJson() => _$QuoteModelToJson(this);
}
