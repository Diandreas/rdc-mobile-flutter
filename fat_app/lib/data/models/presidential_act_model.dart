class PresidentialActModel {
  final int id;
  final String title;
  final String? description;
  final String? documentUrl;
  final String content;
  final String actType;
  final String actNumber;
  final DateTime signatureDate;
  final String signatureLocation;
  final bool isFeatured;
  final bool isActive;
  final bool showInApp;
  final DateTime createdAt;
  final DateTime updatedAt;

  const PresidentialActModel({
    required this.id,
    required this.title,
    this.description,
    this.documentUrl,
    required this.content,
    required this.actType,
    required this.actNumber,
    required this.signatureDate,
    required this.signatureLocation,
    required this.isFeatured,
    required this.isActive,
    required this.showInApp,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PresidentialActModel.fromJson(Map<String, dynamic> json) {
    return PresidentialActModel(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String?,
      documentUrl: json['document_url'] as String?,
      content: json['content'] as String,
      actType: json['act_type'] as String,
      actNumber: json['act_number'] as String,
      signatureDate: DateTime.parse(json['signature_date'] as String),
      signatureLocation: json['signature_location'] as String,
      isFeatured: json['is_featured'] as bool,
      isActive: json['is_active'] as bool,
      showInApp: json['show_in_app'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'document_url': documentUrl,
    'content': content,
    'act_type': actType,
    'act_number': actNumber,
    'signature_date': signatureDate.toIso8601String(),
    'signature_location': signatureLocation,
    'is_featured': isFeatured,
    'is_active': isActive,
    'show_in_app': showInApp,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PresidentialActModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'PresidentialActModel(id: $id, title: $title, actType: $actType)';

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
      description: description ?? this.description,
      documentUrl: documentUrl ?? this.documentUrl,
      content: content ?? this.content,
      actType: actType ?? this.actType,
      actNumber: actNumber ?? this.actNumber,
      signatureDate: signatureDate ?? this.signatureDate,
      signatureLocation: signatureLocation ?? this.signatureLocation,
      isFeatured: isFeatured ?? this.isFeatured,
      isActive: isActive ?? this.isActive,
      showInApp: showInApp ?? this.showInApp,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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