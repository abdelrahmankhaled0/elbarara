// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hijri_date_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HijriDateInfo _$HijriDateInfoFromJson(Map<String, dynamic> json) =>
    HijriDateInfo(
      date: json['date'] as String?,
      day: (json['day'] as num?)?.toInt(),
      month: (json['month'] as num?)?.toInt(),
      monthNameArabic: json['month_name_arabic'] as String?,
      year: (json['year'] as num?)?.toInt(),
      daysInMonth: (json['days_in_month'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HijriDateInfoToJson(HijriDateInfo instance) =>
    <String, dynamic>{
      'date': instance.date,
      'day': instance.day,
      'month': instance.month,
      'month_name_arabic': instance.monthNameArabic,
      'year': instance.year,
      'days_in_month': instance.daysInMonth,
    };
