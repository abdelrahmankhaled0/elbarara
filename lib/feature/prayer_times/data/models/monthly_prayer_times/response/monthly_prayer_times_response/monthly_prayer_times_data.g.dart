// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'monthly_prayer_times_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MonthlyPrayerTimesData _$MonthlyPrayerTimesDataFromJson(
  Map<String, dynamic> json,
) => MonthlyPrayerTimesData(
  timezone: json['timezone'] as String?,
  month: (json['month'] as num?)?.toInt(),
  year: (json['year'] as num?)?.toInt(),
  calculationMethod: json['calculation_method'] as String?,
  days: (json['days'] as List<dynamic>?)
      ?.map((e) => PrayerDay.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MonthlyPrayerTimesDataToJson(
  MonthlyPrayerTimesData instance,
) => <String, dynamic>{
  'timezone': instance.timezone,
  'month': instance.month,
  'year': instance.year,
  'calculation_method': instance.calculationMethod,
  'days': instance.days,
};
