// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quran_verse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuranVerse _$QuranVerseFromJson(Map<String, dynamic> json) => QuranVerse(
  verseKey: json['verse_key'] as String?,
  ayah: (json['ayah'] as num?)?.toInt(),
  arabic: json['arabic'] as String?,
  translation: json['translation'] as String?,
);

Map<String, dynamic> _$QuranVerseToJson(QuranVerse instance) =>
    <String, dynamic>{
      'verse_key': instance.verseKey,
      'ayah': instance.ayah,
      'arabic': instance.arabic,
      'translation': instance.translation,
    };
