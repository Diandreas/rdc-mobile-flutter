// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhotoModel _$PhotoModelFromJson(Map<String, dynamic> json) => PhotoModel(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String? ?? '',
  imageUrl: json['image_url'] as String? ?? '',
  category: json['category'] == null
      ? null
      : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
  isFeatured: json['is_featured'] as bool,
  publishedAt: json['published_at'] as String?,
  createdAt: json['created_at'] as String? ?? '',
  thumbnailUrl: json['thumbnail_url'] as String?,
  author: json['author'] as String?,
  location: json['location'] as String?,
  date: json['date'] as String?,
  biography: json['biography'] as String?,
  birthDate: json['birth_date'] as String?,
  birthPlace: json['birth_place'] as String?,
  partyAffiliation: json['party_affiliation'] as String?,
  education: (json['education'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  presidentialTerms: (json['presidential_terms'] as List<dynamic>?)
      ?.map((e) => Map<String, String>.from(e as Map))
      .toList(),
  primeMinisterTerms: (json['prime_minister_terms'] as List<dynamic>?)
      ?.map((e) => Map<String, String>.from(e as Map))
      .toList(),
  religion: json['religion'] as String?,
  residence: json['residence'] as String?,
);

Map<String, dynamic> _$PhotoModelToJson(PhotoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'image_url': instance.imageUrl,
      'category': instance.category,
      'is_featured': instance.isFeatured,
      'published_at': instance.publishedAt,
      'created_at': instance.createdAt,
      'thumbnail_url': instance.thumbnailUrl,
      'author': instance.author,
      'location': instance.location,
      'date': instance.date,
      'biography': instance.biography,
      'birth_date': instance.birthDate,
      'birth_place': instance.birthPlace,
      'party_affiliation': instance.partyAffiliation,
      'education': instance.education,
      'presidential_terms': instance.presidentialTerms,
      'prime_minister_terms': instance.primeMinisterTerms,
      'religion': instance.religion,
      'residence': instance.residence,
    };
