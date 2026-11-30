// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mutashabih_verse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MutashabihVerse _$MutashabihVerseFromJson(Map<String, dynamic> json) =>
    MutashabihVerse(
      verseKey: json['verse_key'] as String?,
      surah: (json['surah'] as num?)?.toInt(),
      ayah: (json['ayah'] as num?)?.toInt(),
      surahNameArabic: json['surah_name_arabic'] as String?,
      surahNameEnglish: json['surah_name_english'] as String?,
      arabic: json['arabic'] as String?,
      translation: json['translation'] as String?,
      similarVerses: (json['similar_verses'] as List<dynamic>?)
          ?.map((e) => SimilarVerse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MutashabihVerseToJson(MutashabihVerse instance) =>
    <String, dynamic>{
      'verse_key': instance.verseKey,
      'surah': instance.surah,
      'ayah': instance.ayah,
      'surah_name_arabic': instance.surahNameArabic,
      'surah_name_english': instance.surahNameEnglish,
      'arabic': instance.arabic,
      'translation': instance.translation,
      'similar_verses': instance.similarVerses,
    };
