// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'juz_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JuzData _$JuzDataFromJson(Map<String, dynamic> json) => JuzData(
  juzNumber: (json['juz_number'] as num?)?.toInt(),
  totalVerses: (json['total_verses'] as num?)?.toInt(),
  verses: (json['verses'] as List<dynamic>?)
      ?.map((e) => QuranVerse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$JuzDataToJson(JuzData instance) => <String, dynamic>{
  'juz_number': instance.juzNumber,
  'total_verses': instance.totalVerses,
  'verses': instance.verses,
};
