// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'surahs_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SurahsData _$SurahsDataFromJson(Map<String, dynamic> json) => SurahsData(
  total: (json['total'] as num?)?.toInt(),
  surahs: (json['surahs'] as List<dynamic>?)
      ?.map((e) => SurahInfo.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SurahsDataToJson(SurahsData instance) =>
    <String, dynamic>{'total': instance.total, 'surahs': instance.surahs};
