// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gregorian_date_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GregorianDateInfo _$GregorianDateInfoFromJson(Map<String, dynamic> json) =>
    GregorianDateInfo(
      date: json['date'] as String?,
      day: (json['day'] as num?)?.toInt(),
      month: (json['month'] as num?)?.toInt(),
      year: (json['year'] as num?)?.toInt(),
      dayOfWeek: json['day_of_week'] as String?,
    );

Map<String, dynamic> _$GregorianDateInfoToJson(GregorianDateInfo instance) =>
    <String, dynamic>{
      'date': instance.date,
      'day': instance.day,
      'month': instance.month,
      'year': instance.year,
      'day_of_week': instance.dayOfWeek,
    };
