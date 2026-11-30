// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hadith.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Hadith _$HadithFromJson(Map<String, dynamic> json) => Hadith(
  id: json['id'] as String?,
  collection: json['collection'] as String?,
  collectionName: json['collection_name'] as String?,
  hadithnumber: (json['hadithnumber'] as num?)?.toInt(),
  arabic: json['arabic'] as String?,
  english: json['english'] as String?,
  grade: json['grade'],
);

Map<String, dynamic> _$HadithToJson(Hadith instance) => <String, dynamic>{
  'id': instance.id,
  'collection': instance.collection,
  'collection_name': instance.collectionName,
  'hadithnumber': instance.hadithnumber,
  'arabic': instance.arabic,
  'english': instance.english,
  'grade': instance.grade,
};
