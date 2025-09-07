import 'package:json_annotation/json_annotation.dart';

part 'social_link_model.g.dart';

@JsonSerializable()
class SocialLinkModel {
  final int id;
  final String platform;
  final String url;
  final String icon;
  @JsonKey(name: 'is_active')
  final bool isActive;
  final int order;

  SocialLinkModel({
    required this.id,
    required this.platform,
    required this.url,
    required this.icon,
    required this.isActive,
    required this.order,
  });

  factory SocialLinkModel.fromJson(Map<String, dynamic> json) =>
      _$SocialLinkModelFromJson(json);

  Map<String, dynamic> toJson() => _$SocialLinkModelToJson(this);
}
