// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dua.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Dua _$DuaFromJson(Map<String, dynamic> json) => Dua(
  id: (json['id'] as num?)?.toInt(),
  category: json['category'] as String?,
  title: json['title'] as String?,
  arabic: json['arabic'] as String?,
  transliteration: json['transliteration'] as String?,
  translation: json['translation'] as String?,
  source: json['source'] as String?,
  repeat: (json['repeat'] as num?)?.toInt(),
  reference: json['reference'] as String?,
);

Map<String, dynamic> _$DuaToJson(Dua instance) => <String, dynamic>{
  'id': instance.id,
  'category': instance.category,
  'title': instance.title,
  'arabic': instance.arabic,
  'transliteration': instance.transliteration,
  'translation': instance.translation,
  'source': instance.source,
  'repeat': instance.repeat,
  'reference': instance.reference,
};
