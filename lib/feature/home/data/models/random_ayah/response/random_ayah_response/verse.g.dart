// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Verse _$VerseFromJson(Map<String, dynamic> json) => Verse(
  verseKey: json['verse_key'] as String?,
  ayah: (json['ayah'] as num?)?.toInt(),
  arabic: json['arabic'] as String?,
  transliteration: json['transliteration'] as String?,
);

Map<String, dynamic> _$VerseToJson(Verse instance) => <String, dynamic>{
  'verse_key': instance.verseKey,
  'ayah': instance.ayah,
  'arabic': instance.arabic,
  'transliteration': instance.transliteration,
};
