// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ayah_words_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AyahWordsData _$AyahWordsDataFromJson(Map<String, dynamic> json) =>
    AyahWordsData(
      surah: (json['surah'] as num?)?.toInt(),
      ayah: (json['ayah'] as num?)?.toInt(),
      verseKey: json['verse_key'] as String?,
      wordCount: (json['word_count'] as num?)?.toInt(),
      words: (json['words'] as List<dynamic>?)
          ?.map((e) => Word.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AyahWordsDataToJson(AyahWordsData instance) =>
    <String, dynamic>{
      'surah': instance.surah,
      'ayah': instance.ayah,
      'verse_key': instance.verseKey,
      'word_count': instance.wordCount,
      'words': instance.words,
    };
