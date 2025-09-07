import 'package:json_annotation/json_annotation.dart';

part 'app_config_model.g.dart';

@JsonSerializable()
class AppConfigModel {
  final String appName;
  final String appVersion;
  final String apiVersion;
  final String environment;
  final Map<String, dynamic> features;
  final Map<String, dynamic> settings;
  final String? maintenanceMessage;
  final bool maintenanceMode;
  final String? updateUrl;
  final String? updateMessage;
  final bool forceUpdate;

  const AppConfigModel({
    required this.appName,
    required this.appVersion,
    required this.apiVersion,
    required this.environment,
    required this.features,
    required this.settings,
    this.maintenanceMessage,
    this.maintenanceMode = false,
    this.updateUrl,
    this.updateMessage,
    this.forceUpdate = false,
  });

  factory AppConfigModel.fromJson(Map<String, dynamic> json) =>
      _$AppConfigModelFromJson(json);

  Map<String, dynamic> toJson() => _$AppConfigModelToJson(this);

  AppConfigModel copyWith({
    String? appName,
    String? appVersion,
    String? apiVersion,
    String? environment,
    Map<String, dynamic>? features,
    Map<String, dynamic>? settings,
    String? maintenanceMessage,
    bool? maintenanceMode,
    String? updateUrl,
    String? updateMessage,
    bool? forceUpdate,
  }) {
    return AppConfigModel(
      appName: appName ?? this.appName,
      appVersion: appVersion ?? this.appVersion,
      apiVersion: apiVersion ?? this.apiVersion,
      environment: environment ?? this.environment,
      features: features ?? this.features,
      settings: settings ?? this.settings,
      maintenanceMessage: maintenanceMessage ?? this.maintenanceMessage,
      maintenanceMode: maintenanceMode ?? this.maintenanceMode,
      updateUrl: updateUrl ?? this.updateUrl,
      updateMessage: updateMessage ?? this.updateMessage,
      forceUpdate: forceUpdate ?? this.forceUpdate,
    );
  }

  @override
  String toString() {
    return 'AppConfigModel(appName: $appName, appVersion: $appVersion, apiVersion: $apiVersion, environment: $environment, maintenanceMode: $maintenanceMode)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AppConfigModel &&
        other.appName == appName &&
        other.appVersion == appVersion &&
        other.apiVersion == apiVersion &&
        other.environment == environment &&
        other.maintenanceMode == maintenanceMode;
  }

  @override
  int get hashCode {
    return appName.hashCode ^
        appVersion.hashCode ^
        apiVersion.hashCode ^
        environment.hashCode ^
        maintenanceMode.hashCode;
  }
}

