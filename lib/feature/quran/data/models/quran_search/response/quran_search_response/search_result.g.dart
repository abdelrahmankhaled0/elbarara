// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchResult _$SearchResultFromJson(Map<String, dynamic> json) => SearchResult(
  verseKey: json['verse_key'] as String?,
  surahNumber: (json['surah_number'] as num?)?.toInt(),
  surahName: json['surah_name'] as String?,
  ayah: (json['ayah'] as num?)?.toInt(),
  arabic: json['arabic'] as String?,
  translation: json['translation'] as String?,
);

Map<String, dynamic> _$SearchResultToJson(SearchResult instance) =>
    <String, dynamic>{
      'verse_key': instance.verseKey,
      'surah_number': instance.surahNumber,
      'surah_name': instance.surahName,
      'ayah': instance.ayah,
      'arabic': instance.arabic,
      'translation': instance.translation,
    };
