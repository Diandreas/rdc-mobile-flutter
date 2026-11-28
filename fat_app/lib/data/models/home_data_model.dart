import 'package:json_annotation/json_annotation.dart';
import 'speech_model.dart';
import 'news_model.dart';
import 'video_model.dart';
import 'photo_model.dart';
import 'quote_model.dart';
import 'social_link_model.dart';

part 'home_data_model.g.dart';

@JsonSerializable()
class HomeDataModel {
  @JsonKey(name: 'welcome_message')
  final String? welcomeMessage;
  @JsonKey(name: 'quote_of_day')
  final QuoteModel? quoteOfDay;
  @JsonKey(name: 'latest_news')
  final List<NewsModel>? latestNews;
  @JsonKey(name: 'featured_speeches')
  final List<SpeechModel>? featuredSpeeches;
  @JsonKey(name: 'featured_videos')
  final List<VideoModel>? featuredVideos;
  @JsonKey(name: 'featured_photos')
  final List<PhotoModel>? featuredPhotos;
  @JsonKey(name: 'social_links')
  final List<SocialLinkModel>? socialLinks;
  @JsonKey(name: 'app_config')
  final AppConfigModel? appConfig;
  @JsonKey(name: 'stats')
  final StatsModel? stats;

  HomeDataModel({
    this.welcomeMessage,
    this.quoteOfDay,
    this.latestNews,
    this.featuredSpeeches,
    this.featuredVideos,
    this.featuredPhotos,
    this.socialLinks,
    this.appConfig,
    this.stats,
  });

  factory HomeDataModel.fromJson(Map<String, dynamic> json) =>
      _$HomeDataModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$HomeDataModelToJson(this);
}

@JsonSerializable()
class AppConfigModel {
  @JsonKey(name: 'app_name')
  final String appName;
  @JsonKey(name: 'app_version')
  final String appVersion;
  @JsonKey(name: 'min_version')
  final String? minVersion;
  @JsonKey(name: 'force_update')
  final bool forceUpdate;
  @JsonKey(name: 'maintenance_mode')
  final bool maintenanceMode;
  @JsonKey(name: 'maintenance_message')
  final String? maintenanceMessage;
  @JsonKey(name: 'contact_email')
  final String? contactEmail;
  @JsonKey(name: 'contact_phone')
  final String? contactPhone;
  @JsonKey(name: 'privacy_policy_url')
  final String? privacyPolicyUrl;
  @JsonKey(name: 'terms_of_service_url')
  final String? termsOfServiceUrl;
  @JsonKey(name: 'ticker')
  final Map<String, dynamic>? ticker;

  AppConfigModel({
    required this.appName,
    required this.appVersion,
    this.minVersion,
    required this.forceUpdate,
    required this.maintenanceMode,
    this.maintenanceMessage,
    this.contactEmail,
    this.contactPhone,
    this.privacyPolicyUrl,
    this.termsOfServiceUrl,
    this.ticker,
  });

  factory AppConfigModel.fromJson(Map<String, dynamic> json) =>
      _$AppConfigModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$AppConfigModelToJson(this);
}

@JsonSerializable()
class StatsModel {
  @JsonKey(name: 'total_speeches')
  final int totalSpeeches;
  @JsonKey(name: 'total_videos')
  final int totalVideos;
  @JsonKey(name: 'total_news')
  final int totalNews;
  @JsonKey(name: 'total_photos')
  final int totalPhotos;
  @JsonKey(name: 'total_quotes')
  final int totalQuotes;
  @JsonKey(name: 'total_views')
  final int totalViews;

  StatsModel({
    required this.totalSpeeches,
    required this.totalVideos,
    required this.totalNews,
    required this.totalPhotos,
    required this.totalQuotes,
    required this.totalViews,
  });

  factory StatsModel.fromJson(Map<String, dynamic> json) =>
      _$StatsModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$StatsModelToJson(this);
}
