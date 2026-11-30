// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tafsir_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TafsirData _$TafsirDataFromJson(Map<String, dynamic> json) => TafsirData(
  verseKey: json['verse_key'] as String?,
  tafsir: json['tafsir'] == null
      ? null
      : Tafsir.fromJson(json['tafsir'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TafsirDataToJson(TafsirData instance) =>
    <String, dynamic>{
      'verse_key': instance.verseKey,
      'tafsir': instance.tafsir,
    };
