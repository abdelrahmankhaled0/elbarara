// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hijri.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Hijri _$HijriFromJson(Map<String, dynamic> json) => Hijri(
  year: (json['year'] as num?)?.toInt(),
  month: (json['month'] as num?)?.toInt(),
  day: (json['day'] as num?)?.toInt(),
  monthName: json['month_name'] as String?,
  monthArabic: json['month_arabic'] as String?,
  daysInMonth: (json['days_in_month'] as num?)?.toInt(),
  dateFormatted: json['date_formatted'] as String?,
  monthNote: json['month_note'],
  isSacredMonth: json['is_sacred_month'] as bool?,
);

Map<String, dynamic> _$HijriToJson(Hijri instance) => <String, dynamic>{
  'year': instance.year,
  'month': instance.month,
  'day': instance.day,
  'month_name': instance.monthName,
  'month_arabic': instance.monthArabic,
  'days_in_month': instance.daysInMonth,
  'date_formatted': instance.dateFormatted,
  'month_note': instance.monthNote,
  'is_sacred_month': instance.isSacredMonth,
};
