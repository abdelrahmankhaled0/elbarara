// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer_datetimes.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrayerDatetimes _$PrayerDatetimesFromJson(
  Map<String, dynamic> json,
) => PrayerDatetimes(
  imsak: json['imsak'] == null ? null : DateTime.parse(json['imsak'] as String),
  fajr: json['fajr'] == null ? null : DateTime.parse(json['fajr'] as String),
  sunrise: json['sunrise'] == null
      ? null
      : DateTime.parse(json['sunrise'] as String),
  dhuhr: json['dhuhr'] == null ? null : DateTime.parse(json['dhuhr'] as String),
  asr: json['asr'] == null ? null : DateTime.parse(json['asr'] as String),
  maghrib: json['maghrib'] == null
      ? null
      : DateTime.parse(json['maghrib'] as String),
  isha: json['isha'] == null ? null : DateTime.parse(json['isha'] as String),
);

Map<String, dynamic> _$PrayerDatetimesToJson(PrayerDatetimes instance) =>
    <String, dynamic>{
      'imsak': instance.imsak?.toIso8601String(),
      'fajr': instance.fajr?.toIso8601String(),
      'sunrise': instance.sunrise?.toIso8601String(),
      'dhuhr': instance.dhuhr?.toIso8601String(),
      'asr': instance.asr?.toIso8601String(),
      'maghrib': instance.maghrib?.toIso8601String(),
      'isha': instance.isha?.toIso8601String(),
    };
