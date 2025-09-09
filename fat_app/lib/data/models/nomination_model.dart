import 'package:json_annotation/json_annotation.dart';

part 'nomination_model.g.dart';

@JsonSerializable()
class NominationModel {
  final int id;
  final String title;
  final String nomineeFullName;
  final String? nomineePreviousPosition;
  final String newPosition;
  final String institution;
  final String department;
  final DateTime nominationDate;
  final DateTime? effectiveDate;
  final String status;
  final String? reason;
  final String? biography;
  final String? qualifications;
  final String? photo;
  final String nominationNumber;
  final String? predecessorName;
  final Map<String, dynamic>? additionalInfo;

  const NominationModel({
    required this.id,
    required this.title,
    required this.nomineeFullName,
    this.nomineePreviousPosition,
    required this.newPosition,
    required this.institution,
    required this.department,
    required this.nominationDate,
    this.effectiveDate,
    required this.status,
    this.reason,
    this.biography,
    this.qualifications,
    this.photo,
    required this.nominationNumber,
    this.predecessorName,
    this.additionalInfo,
  });

  factory NominationModel.fromJson(Map<String, dynamic> json) =>
      _$NominationModelFromJson(json);

  Map<String, dynamic> toJson() => _$NominationModelToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NominationModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  NominationModel copyWith({
    int? id,
    String? title,
    String? nomineeFullName,
    String? nomineePreviousPosition,
    String? newPosition,
    String? institution,
    String? department,
    DateTime? nominationDate,
    DateTime? effectiveDate,
    String? status,
    String? reason,
    String? biography,
    String? qualifications,
    String? photo,
    String? nominationNumber,
    String? predecessorName,
    Map<String, dynamic>? additionalInfo,
  }) {
    return NominationModel(
      id: id ?? this.id,
      title: title ?? this.title,
      nomineeFullName: nomineeFullName ?? this.nomineeFullName,
      nomineePreviousPosition: nomineePreviousPosition ?? this.nomineePreviousPosition,
      newPosition: newPosition ?? this.newPosition,
      institution: institution ?? this.institution,
      department: department ?? this.department,
      nominationDate: nominationDate ?? this.nominationDate,
      effectiveDate: effectiveDate ?? this.effectiveDate,
      status: status ?? this.status,
      reason: reason ?? this.reason,
      biography: biography ?? this.biography,
      qualifications: qualifications ?? this.qualifications,
      photo: photo ?? this.photo,
      nominationNumber: nominationNumber ?? this.nominationNumber,
      predecessorName: predecessorName ?? this.predecessorName,
      additionalInfo: additionalInfo ?? this.additionalInfo,
    );
  }
}

enum NominationStatus {
  active('active', 'En cours'),
  terminated('terminated', 'Terminé'),
  pending('pending', 'En attente'),
  cancelled('cancelled', 'Annulé');

  const NominationStatus(this.value, this.label);
  final String value;
  final String label;
}

enum InstitutionType {
  government('government', 'Gouvernement'),
  presidency('presidency', 'Présidence'),
  parliament('parliament', 'Parlement'),
  judiciary('judiciary', 'Justice'),
  military('military', 'Armée'),
  administration('administration', 'Administration'),
  diplomatic('diplomatic', 'Diplomatie');

  const InstitutionType(this.value, this.label);
  final String value;
  final String label;
}