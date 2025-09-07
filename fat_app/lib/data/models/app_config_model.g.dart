// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_config_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppConfigModel _$AppConfigModelFromJson(Map<String, dynamic> json) =>
    AppConfigModel(
      appName: json['appName'] as String,
      appVersion: json['appVersion'] as String,
      apiVersion: json['apiVersion'] as String,
      environment: json['environment'] as String,
      features: json['features'] as Map<String, dynamic>,
      settings: json['settings'] as Map<String, dynamic>,
      maintenanceMessage: json['maintenanceMessage'] as String?,
      maintenanceMode: json['maintenanceMode'] as bool? ?? false,
      updateUrl: json['updateUrl'] as String?,
      updateMessage: json['updateMessage'] as String?,
      forceUpdate: json['forceUpdate'] as bool? ?? false,
    );

Map<String, dynamic> _$AppConfigModelToJson(AppConfigModel instance) =>
    <String, dynamic>{
      'appName': instance.appName,
      'appVersion': instance.appVersion,
      'apiVersion': instance.apiVersion,
      'environment': instance.environment,
      'features': instance.features,
      'settings': instance.settings,
      'maintenanceMessage': instance.maintenanceMessage,
      'maintenanceMode': instance.maintenanceMode,
      'updateUrl': instance.updateUrl,
      'updateMessage': instance.updateMessage,
      'forceUpdate': instance.forceUpdate,
    };
