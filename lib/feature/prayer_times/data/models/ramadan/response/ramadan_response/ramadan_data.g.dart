// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ramadan_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RamadanData _$RamadanDataFromJson(Map<String, dynamic> json) => RamadanData(
  year: (json['year'] as num?)?.toInt(),
  hijriYear: (json['hijri_year'] as num?)?.toInt(),
  ramadanStart: json['ramadan_start'] as String?,
  ramadanEnd: json['ramadan_end'] as String?,
  ramadanDays: (json['ramadan_days'] as num?)?.toInt(),
  days: (json['days'] as List<dynamic>?)
      ?.map((e) => RamadanDay.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$RamadanDataToJson(RamadanData instance) =>
    <String, dynamic>{
      'year': instance.year,
      'hijri_year': instance.hijriYear,
      'ramadan_start': instance.ramadanStart,
      'ramadan_end': instance.ramadanEnd,
      'ramadan_days': instance.ramadanDays,
      'days': instance.days,
    };
