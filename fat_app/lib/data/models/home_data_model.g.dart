// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeDataModel _$HomeDataModelFromJson(Map<String, dynamic> json) =>
    HomeDataModel(
      welcomeMessage: json['welcome_message'] as String?,
      quoteOfDay: json['quote_of_day'] == null
          ? null
          : QuoteModel.fromJson(json['quote_of_day'] as Map<String, dynamic>),
      latestNews: (json['latest_news'] as List<dynamic>?)
          ?.map((e) => NewsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      featuredSpeeches: (json['featured_speeches'] as List<dynamic>?)
          ?.map((e) => SpeechModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      featuredVideos: (json['featured_videos'] as List<dynamic>?)
          ?.map((e) => VideoModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      featuredPhotos: (json['featured_photos'] as List<dynamic>?)
          ?.map((e) => PhotoModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      socialLinks: (json['social_links'] as List<dynamic>?)
          ?.map((e) => SocialLinkModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      appConfig: json['app_config'] == null
          ? null
          : AppConfigModel.fromJson(json['app_config'] as Map<String, dynamic>),
      stats: json['stats'] == null
          ? null
          : StatsModel.fromJson(json['stats'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HomeDataModelToJson(HomeDataModel instance) =>
    <String, dynamic>{
      'welcome_message': instance.welcomeMessage,
      'quote_of_day': instance.quoteOfDay,
      'latest_news': instance.latestNews,
      'featured_speeches': instance.featuredSpeeches,
      'featured_videos': instance.featuredVideos,
      'featured_photos': instance.featuredPhotos,
      'social_links': instance.socialLinks,
      'app_config': instance.appConfig,
      'stats': instance.stats,
    };

AppConfigModel _$AppConfigModelFromJson(Map<String, dynamic> json) =>
    AppConfigModel(
      appName: json['app_name'] as String,
      appVersion: json['app_version'] as String,
      minVersion: json['min_version'] as String?,
      forceUpdate: json['force_update'] as bool,
      maintenanceMode: json['maintenance_mode'] as bool,
      maintenanceMessage: json['maintenance_message'] as String?,
      contactEmail: json['contact_email'] as String?,
      contactPhone: json['contact_phone'] as String?,
      privacyPolicyUrl: json['privacy_policy_url'] as String?,
      termsOfServiceUrl: json['terms_of_service_url'] as String?,
      ticker: json['ticker'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$AppConfigModelToJson(AppConfigModel instance) =>
    <String, dynamic>{
      'app_name': instance.appName,
      'app_version': instance.appVersion,
      'min_version': instance.minVersion,
      'force_update': instance.forceUpdate,
      'maintenance_mode': instance.maintenanceMode,
      'maintenance_message': instance.maintenanceMessage,
      'contact_email': instance.contactEmail,
      'contact_phone': instance.contactPhone,
      'privacy_policy_url': instance.privacyPolicyUrl,
      'terms_of_service_url': instance.termsOfServiceUrl,
      'ticker': instance.ticker,
    };

StatsModel _$StatsModelFromJson(Map<String, dynamic> json) => StatsModel(
  totalSpeeches: (json['total_speeches'] as num).toInt(),
  totalVideos: (json['total_videos'] as num).toInt(),
  totalNews: (json['total_news'] as num).toInt(),
  totalPhotos: (json['total_photos'] as num).toInt(),
  totalQuotes: (json['total_quotes'] as num).toInt(),
  totalViews: (json['total_views'] as num).toInt(),
);

Map<String, dynamic> _$StatsModelToJson(StatsModel instance) =>
    <String, dynamic>{
      'total_speeches': instance.totalSpeeches,
      'total_videos': instance.totalVideos,
      'total_news': instance.totalNews,
      'total_photos': instance.totalPhotos,
      'total_quotes': instance.totalQuotes,
      'total_views': instance.totalViews,
    };
