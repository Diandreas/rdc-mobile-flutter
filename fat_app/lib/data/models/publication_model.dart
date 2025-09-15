import 'package:json_annotation/json_annotation.dart';

part 'publication_model.g.dart';

@JsonSerializable()
class PublicationModel {
  final int id;
  final String title;
  final String? description;
  
  @JsonKey(name: 'file_path')
  final String filePath;
  
  @JsonKey(name: 'preview_image_url')
  final String? previewImageUrl;
  
  @JsonKey(name: 'created_at')
  final String? createdAt;
  
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  PublicationModel({
    required this.id,
    required this.title,
    this.description,
    required this.filePath,
    this.previewImageUrl,
    this.createdAt,
    this.updatedAt,
  });

  factory PublicationModel.fromJson(Map<String, dynamic> json) =>
      _$PublicationModelFromJson(json);

  Map<String, dynamic> toJson() => _$PublicationModelToJson(this);

  String get downloadUrl => '/api/publications/$id/download';
  
  String get formattedDate {
    if (createdAt == null) return '';
    try {
      final date = DateTime.parse(createdAt!);
      return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    } catch (e) {
      return createdAt ?? '';
    }
  }
  
  Map<String, String> get httpHeaders {
    return {
      'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
      'Accept': 'image/avif,image/webp,image/apng,image/svg+xml,image/*,*/*;q=0.8',
      'Accept-Language': 'fr-FR,fr;q=0.9,en-US;q=0.8,en;q=0.7',
      'Referer': 'https://presidence.cg/',
      'Connection': 'keep-alive',
    };
  }
}

@JsonSerializable()
class PublicationResponseModel {
  final bool success;
  final String message;
  final List<PublicationModel>? data;

  PublicationResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory PublicationResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PublicationResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PublicationResponseModelToJson(this);
}
