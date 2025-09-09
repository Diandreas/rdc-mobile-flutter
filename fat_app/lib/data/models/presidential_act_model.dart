import 'package:json_annotation/json_annotation.dart';

import 'presidential_act.dart';

part 'presidential_act_model.g.dart';

@JsonSerializable()
class PresidentialActModel {
  final int id;
  final String title;
  final String content;
  final String type;
  final String category;
  final String number;
  final DateTime datePublished;
  final DateTime? dateEffective;
  final String status;
  final String? summary;
  final String? officialJournalRef;
  final List<String>? tags;
  final List<String>? relatedActIds;
  final Map<String, dynamic>? metadata;

  const PresidentialActModel({
    required this.id,
    required this.title,
    required this.content,
    required this.type,
    required this.category,
    required this.number,
    required this.datePublished,
    this.dateEffective,
    required this.status,
    this.summary,
    this.officialJournalRef,
    this.tags,
    this.relatedActIds,
    this.metadata,
  });

  factory PresidentialActModel.fromJson(Map<String, dynamic> json) =>
      _$PresidentialActModelFromJson(json);

  Map<String, dynamic> toJson() => _$PresidentialActModelToJson(this);

  PresidentialAct toEntity() {
    return PresidentialAct(
      id: id.toString(),
      title: title,
      date: datePublished.toIso8601String(),
      content: content,
      category: category,
      status: status,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PresidentialActModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'PresidentialActModel(id: $id, title: $title, type: $type)';

  PresidentialActModel copyWith({
    int? id,
    String? title,
    String? content,
    String? type,
    String? category,
    String? number,
    DateTime? datePublished,
    DateTime? dateEffective,
    String? status,
    String? summary,
    String? officialJournalRef,
    List<String>? tags,
    List<String>? relatedActIds,
    Map<String, dynamic>? metadata,
  }) {
    return PresidentialActModel(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      type: type ?? this.type,
      category: category ?? this.category,
      number: number ?? this.number,
      datePublished: datePublished ?? this.datePublished,
      dateEffective: dateEffective ?? this.dateEffective,
      status: status ?? this.status,
      summary: summary ?? this.summary,
      officialJournalRef: officialJournalRef ?? this.officialJournalRef,
      tags: tags ?? this.tags,
      relatedActIds: relatedActIds ?? this.relatedActIds,
      metadata: metadata ?? this.metadata,
    );
  }
}

// Énumérations pour les types d'actes
enum ActType {
  decree('decree', 'Décret'),
  order('order', 'Ordonnance'),
  nomination('nomination', 'Nomination'),
  law('law', 'Loi promulguée'),
  communication('communication', 'Communiqué officiel'),
  agreement('agreement', 'Accord international');

  const ActType(this.value, this.label);
  final String value;
  final String label;
}

enum ActStatus {
  active('active', 'En vigueur'),
  abrogated('abrogated', 'Abrogé'),
  suspended('suspended', 'Suspendu'),
  draft('draft', 'Projet');

  const ActStatus(this.value, this.label);
  final String value;
  final String label;
}

enum ActCategory {
  institutional('institutional', 'Institutionnel'),
  economic('economic', 'Économique'),
  social('social', 'Social'),
  defense('defense', 'Défense'),
  justice('justice', 'Justice'),
  diplomatic('diplomatic', 'Diplomatique'),
  administrative('administrative', 'Administratif');

  const ActCategory(this.value, this.label);
  final String value;
  final String label;
}