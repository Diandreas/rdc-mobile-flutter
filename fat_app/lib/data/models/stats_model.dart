import 'package:json_annotation/json_annotation.dart';

part 'stats_model.g.dart';

@JsonSerializable()
class StatsModel {
  final int totalSpeeches;
  final int totalNews;
  final int totalVideos;
  final int totalPhotos;
  final int totalQuotes;
  final int totalCategories;
  final Map<String, int> speechesByYear;
  final Map<String, int> newsByCategory;
  final Map<String, int> videosByCategory;
  final Map<String, int> photosByCategory;
  final DateTime lastUpdate;

  const StatsModel({
    required this.totalSpeeches,
    required this.totalNews,
    required this.totalVideos,
    required this.totalPhotos,
    required this.totalQuotes,
    required this.totalCategories,
    required this.speechesByYear,
    required this.newsByCategory,
    required this.videosByCategory,
    required this.photosByCategory,
    required this.lastUpdate,
  });

  factory StatsModel.fromJson(Map<String, dynamic> json) =>
      _$StatsModelFromJson(json);

  Map<String, dynamic> toJson() => _$StatsModelToJson(this);

  StatsModel copyWith({
    int? totalSpeeches,
    int? totalNews,
    int? totalVideos,
    int? totalPhotos,
    int? totalQuotes,
    int? totalCategories,
    Map<String, int>? speechesByYear,
    Map<String, int>? newsByCategory,
    Map<String, int>? videosByCategory,
    Map<String, int>? photosByCategory,
    DateTime? lastUpdate,
  }) {
    return StatsModel(
      totalSpeeches: totalSpeeches ?? this.totalSpeeches,
      totalNews: totalNews ?? this.totalNews,
      totalVideos: totalVideos ?? this.totalVideos,
      totalPhotos: totalPhotos ?? this.totalPhotos,
      totalQuotes: totalQuotes ?? this.totalQuotes,
      totalCategories: totalCategories ?? this.totalCategories,
      speechesByYear: speechesByYear ?? this.speechesByYear,
      newsByCategory: newsByCategory ?? this.newsByCategory,
      videosByCategory: videosByCategory ?? this.videosByCategory,
      photosByCategory: photosByCategory ?? this.photosByCategory,
      lastUpdate: lastUpdate ?? this.lastUpdate,
    );
  }

  @override
  String toString() {
    return 'StatsModel(totalSpeeches: $totalSpeeches, totalNews: $totalNews, totalVideos: $totalVideos, totalPhotos: $totalPhotos, totalQuotes: $totalQuotes, totalCategories: $totalCategories, lastUpdate: $lastUpdate)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StatsModel &&
        other.totalSpeeches == totalSpeeches &&
        other.totalNews == totalNews &&
        other.totalVideos == totalVideos &&
        other.totalPhotos == totalPhotos &&
        other.totalQuotes == totalQuotes &&
        other.totalCategories == totalCategories &&
        other.lastUpdate == lastUpdate;
  }

  @override
  int get hashCode {
    return totalSpeeches.hashCode ^
        totalNews.hashCode ^
        totalVideos.hashCode ^
        totalPhotos.hashCode ^
        totalQuotes.hashCode ^
        totalCategories.hashCode ^
        lastUpdate.hashCode;
  }
}

