// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'surah.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Surah _$SurahFromJson(Map<String, dynamic> json) => Surah(
  number: (json['number'] as num?)?.toInt(),
  nameArabic: json['name_arabic'] as String?,
  nameEnglish: json['name_english'] as String?,
  nameTranslation: json['name_translation'] as String?,
);

Map<String, dynamic> _$SurahToJson(Surah instance) => <String, dynamic>{
  'number': instance.number,
  'name_arabic': instance.nameArabic,
  'name_english': instance.nameEnglish,
  'name_translation': instance.nameTranslation,
};
