// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer_day.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrayerDay _$PrayerDayFromJson(Map<String, dynamic> json) => PrayerDay(
  date: json['date'] as String?,
  day: (json['day'] as num?)?.toInt(),
  dayName: json['day_name'] as String?,
  prayerTimes: json['prayer_times'] == null
      ? null
      : PrayerTimes.fromJson(json['prayer_times'] as Map<String, dynamic>),
  prayerDatetimes: json['prayer_datetimes'] == null
      ? null
      : PrayerDatetimes.fromJson(
          json['prayer_datetimes'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$PrayerDayToJson(PrayerDay instance) => <String, dynamic>{
  'date': instance.date,
  'day': instance.day,
  'day_name': instance.dayName,
  'prayer_times': instance.prayerTimes,
  'prayer_datetimes': instance.prayerDatetimes,
};
