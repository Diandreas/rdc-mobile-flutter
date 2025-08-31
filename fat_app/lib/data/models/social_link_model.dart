import 'package:json_annotation/json_annotation.dart';

part 'social_link_model.g.dart';

@JsonSerializable()
class SocialLinkModel {
  final int id;
  final String name;
  final String platform;
  final String url;
  final String? username;
  final String? icon;
  final String? color;
  @JsonKey(name: 'followers_count')
  final int? followersCount;
  @JsonKey(name: 'is_active')
  final bool isActive;
  @JsonKey(name: 'sort_order')
  final int sortOrder;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;

  SocialLinkModel({
    required this.id,
    required this.name,
    required this.platform,
    required this.url,
    this.username,
    this.icon,
    this.color,
    this.followersCount,
    required this.isActive,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SocialLinkModel.fromJson(Map<String, dynamic> json) =>
      _$SocialLinkModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$SocialLinkModelToJson(this);

  String get displayName {
    return username ?? name;
  }

  String get formattedFollowersCount {
    if (followersCount == null) return '';
    if (followersCount! < 1000) return followersCount.toString();
    if (followersCount! < 1000000) {
      return '${(followersCount! / 1000).toStringAsFixed(1)}K';
    }
    return '${(followersCount! / 1000000).toStringAsFixed(1)}M';
  }
}
