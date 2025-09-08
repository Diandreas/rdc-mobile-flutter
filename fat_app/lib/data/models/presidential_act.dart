import 'package:json_annotation/json_annotation.dart';

part 'presidential_act.g.dart';

@JsonSerializable()
class PresidentialAct {
  final String id;
  final String title;
  final String date;
  final String content;
  final String category;
  final String status;
  final String? documentUrl;

  PresidentialAct({
    required this.id,
    required this.title,
    required this.date,
    required this.content,
    required this.category,
    required this.status,
    this.documentUrl,
  });

  factory PresidentialAct.fromJson(Map<String, dynamic> json) =>
      _$PresidentialActFromJson(json);

  Map<String, dynamic> toJson() => _$PresidentialActToJson(this);
}
