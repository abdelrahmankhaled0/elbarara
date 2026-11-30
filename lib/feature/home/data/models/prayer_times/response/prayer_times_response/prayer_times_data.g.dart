// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer_times_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrayerTimesData _$PrayerTimesDataFromJson(Map<String, dynamic> json) =>
    PrayerTimesData(
      date: json['date'] as String?,
      timezone: json['timezone'] as String?,
      calculationMethod: json['calculation_method'] as String?,
      madhab: json['madhab'] as String?,
      prayerTimes: json['prayer_times'] == null
          ? null
          : PrayerTimes.fromJson(json['prayer_times'] as Map<String, dynamic>),
      prayerDatetimes: json['prayer_datetimes'] == null
          ? null
          : PrayerDatetimes.fromJson(
              json['prayer_datetimes'] as Map<String, dynamic>,
            ),
      currentStatus: json['current_status'] == null
          ? null
          : CurrentStatus.fromJson(
              json['current_status'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$PrayerTimesDataToJson(PrayerTimesData instance) =>
    <String, dynamic>{
      'date': instance.date,
      'timezone': instance.timezone,
      'calculation_method': instance.calculationMethod,
      'madhab': instance.madhab,
      'prayer_times': instance.prayerTimes,
      'prayer_datetimes': instance.prayerDatetimes,
      'current_status': instance.currentStatus,
    };
