import 'package:json_annotation/json_annotation.dart';

part 'biography_model.g.dart';

@JsonSerializable()
class BiographyModel {
  final int id;
  final String title;
  final String slug;
  final String content;
  final String? period;
  @JsonKey(name: 'start_date')
  final String? startDate;
  @JsonKey(name: 'end_date')
  final String? endDate;
  final String? position;
  final String? institution;
  final String? location;
  final String? type; // education, career, achievement, personal
  @JsonKey(name: 'sort_order')
  final int sortOrder;
  @JsonKey(name: 'is_milestone')
  final bool isMilestone;
  @JsonKey(name: 'is_published')
  final bool isPublished;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;
  final List<String>? images;
  final Map<String, dynamic>? metadata;

  BiographyModel({
    required this.id,
    required this.title,
    required this.slug,
    required this.content,
    this.period,
    this.startDate,
    this.endDate,
    this.position,
    this.institution,
    this.location,
    this.type,
    required this.sortOrder,
    required this.isMilestone,
    required this.isPublished,
    required this.createdAt,
    required this.updatedAt,
    this.images,
    this.metadata,
  });

  factory BiographyModel.fromJson(Map<String, dynamic> json) =>
      _$BiographyModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$BiographyModelToJson(this);

  DateTime? get startDateTime {
    if (startDate == null) return null;
    return DateTime.tryParse(startDate!);
  }

  DateTime? get endDateTime {
    if (endDate == null) return null;
    return DateTime.tryParse(endDate!);
  }

  String get shareText {
    return 'Biographie: $title\n\nDécouvrez plus sur l\'application officielle du Président Faustin Archange Touadéra';
  }
}
