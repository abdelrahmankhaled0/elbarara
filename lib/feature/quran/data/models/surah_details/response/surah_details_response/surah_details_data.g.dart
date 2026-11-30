// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'surah_details_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SurahDetailsData _$SurahDetailsDataFromJson(Map<String, dynamic> json) =>
    SurahDetailsData(
      surah: json['surah'] == null
          ? null
          : SurahInfo.fromJson(json['surah'] as Map<String, dynamic>),
      totalVerses: (json['total_verses'] as num?)?.toInt(),
      verses: (json['verses'] as List<dynamic>?)
          ?.map((e) => QuranVerse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SurahDetailsDataToJson(SurahDetailsData instance) =>
    <String, dynamic>{
      'surah': instance.surah,
      'total_verses': instance.totalVerses,
      'verses': instance.verses,
    };
