import 'package:json_annotation/json_annotation.dart';

part 'api_response_model.g.dart';

@JsonSerializable()
class PaginationMetaModel {
  @JsonKey(name: 'current_page')
  final int currentPage;
  final int total;
  @JsonKey(name: 'per_page')
  final int perPage;
  @JsonKey(name: 'last_page')
  final int? lastPage;
  @JsonKey(name: 'from')
  final int? from;
  @JsonKey(name: 'to')
  final int? to;

  PaginationMetaModel({
    required this.currentPage,
    required this.total,
    required this.perPage,
    this.lastPage,
    this.from,
    this.to,
  });

  factory PaginationMetaModel.fromJson(Map<String, dynamic> json) =>
      _$PaginationMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationMetaModelToJson(this);
}



// Classes utilitaires pour les réponses API
class ApiResponse<T> {
  final bool success;
  final String? message;
  final T? data;
  final Map<String, dynamic>? meta;
  final Map<String, dynamic>? errors;

  ApiResponse({
    required this.success,
    this.message,
    this.data,
    this.meta,
    this.errors,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    return ApiResponse<T>(
      success: json['success'] ?? false,
      message: json['message'],
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      meta: json['meta'],
      errors: json['errors'],
    );
  }
}

class PaginatedResponse<T> {
  final List<T> data;
  final int count;
  final PaginationMetaModel? meta;

  PaginatedResponse({
    required this.data,
    required this.count,
    this.meta,
  });

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    return PaginatedResponse<T>(
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => fromJsonT(item as Map<String, dynamic>))
              .toList() ??
          [],
      count: json['count'] ?? 0,
      meta: json['meta'] != null
          ? PaginationMetaModel.fromJson(json['meta'])
          : null,
    );
  }
}
