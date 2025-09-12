import 'package:json_annotation/json_annotation.dart';
import 'presidential_act_model.dart';

part 'presidential_act.g.dart';

class PresidentialAct {
  final String id;
  final String title;
  final String? description;
  final String documentUrl;
  final String content;
  final ActType type;
  final String actNumber;
  final DateTime signatureDate;
  final String signatureLocation;
  final bool isFeatured;
  final bool isActive;
  final bool showInApp;
  final DateTime createdAt;
  final DateTime updatedAt;

  PresidentialAct({
    required this.id,
    required this.title,
    this.description,
    required this.documentUrl,
    required this.content,
    required this.type,
    required this.actNumber,
    required this.signatureDate,
    required this.signatureLocation,
    required this.isFeatured,
    required this.isActive,
    required this.showInApp,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PresidentialAct.fromJson(Map<String, dynamic> json) {
    return PresidentialAct(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      documentUrl: json['documentUrl'] as String,
      content: json['content'] as String,
      type: ActType.values.firstWhere(
        (type) => type.value == json['type'],
        orElse: () => ActType.decree,
      ),
      actNumber: json['actNumber'] as String,
      signatureDate: DateTime.parse(json['signatureDate'] as String),
      signatureLocation: json['signatureLocation'] as String,
      isFeatured: json['isFeatured'] as bool,
      isActive: json['isActive'] as bool,
      showInApp: json['showInApp'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'documentUrl': documentUrl,
        'content': content,
        'type': type.value,
        'actNumber': actNumber,
        'signatureDate': signatureDate.toIso8601String(),
        'signatureLocation': signatureLocation,
        'isFeatured': isFeatured,
        'isActive': isActive,
        'showInApp': showInApp,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };
}
}
