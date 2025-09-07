import 'package:json_annotation/json_annotation.dart';

part 'contact_response_model.g.dart';

@JsonSerializable()
class ContactResponseModel {
  final bool success;
  final String message;
  final String? referenceId;
  final DateTime timestamp;

  const ContactResponseModel({
    required this.success,
    required this.message,
    this.referenceId,
    required this.timestamp,
  });

  factory ContactResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ContactResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContactResponseModelToJson(this);

  ContactResponseModel copyWith({
    bool? success,
    String? message,
    String? referenceId,
    DateTime? timestamp,
  }) {
    return ContactResponseModel(
      success: success ?? this.success,
      message: message ?? this.message,
      referenceId: referenceId ?? this.referenceId,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  String toString() {
    return 'ContactResponseModel(success: $success, message: $message, referenceId: $referenceId, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ContactResponseModel &&
        other.success == success &&
        other.message == message &&
        other.referenceId == referenceId &&
        other.timestamp == timestamp;
  }

  @override
  int get hashCode {
    return success.hashCode ^
        message.hashCode ^
        referenceId.hashCode ^
        timestamp.hashCode;
  }
}

