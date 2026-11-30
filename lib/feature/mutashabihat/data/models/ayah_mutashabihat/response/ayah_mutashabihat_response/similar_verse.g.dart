// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'similar_verse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SimilarVerse _$SimilarVerseFromJson(Map<String, dynamic> json) => SimilarVerse(
  verseKey: json['verse_key'] as String?,
  surah: (json['surah'] as num?)?.toInt(),
  ayah: (json['ayah'] as num?)?.toInt(),
  surahNameArabic: json['surah_name_arabic'] as String?,
  surahNameEnglish: json['surah_name_english'] as String?,
  arabic: json['arabic'] as String?,
  translation: json['translation'] as String?,
);

Map<String, dynamic> _$SimilarVerseToJson(SimilarVerse instance) =>
    <String, dynamic>{
      'verse_key': instance.verseKey,
      'surah': instance.surah,
      'ayah': instance.ayah,
      'surah_name_arabic': instance.surahNameArabic,
      'surah_name_english': instance.surahNameEnglish,
      'arabic': instance.arabic,
      'translation': instance.translation,
    };
