// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ramadan_day.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RamadanDay _$RamadanDayFromJson(Map<String, dynamic> json) => RamadanDay(
  day: (json['day'] as num?)?.toInt(),
  date: json['date'] as String?,
  hijriDate: json['hijri_date'] as String?,
  third: json['third'] as String?,
  fajr: json['fajr'] as String?,
  sunrise: json['sunrise'] as String?,
  dhuhr: json['dhuhr'] as String?,
  asr: json['asr'] as String?,
  maghrib: json['maghrib'] as String?,
  isha: json['isha'] as String?,
);

Map<String, dynamic> _$RamadanDayToJson(RamadanDay instance) =>
    <String, dynamic>{
      'day': instance.day,
      'date': instance.date,
      'hijri_date': instance.hijriDate,
      'third': instance.third,
      'fajr': instance.fajr,
      'sunrise': instance.sunrise,
      'dhuhr': instance.dhuhr,
      'asr': instance.asr,
      'maghrib': instance.maghrib,
      'isha': instance.isha,
    };
