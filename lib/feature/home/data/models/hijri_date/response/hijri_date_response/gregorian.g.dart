// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gregorian.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Gregorian _$GregorianFromJson(Map<String, dynamic> json) => Gregorian(
  year: (json['year'] as num?)?.toInt(),
  month: (json['month'] as num?)?.toInt(),
  day: (json['day'] as num?)?.toInt(),
  date: json['date'] as String?,
);

Map<String, dynamic> _$GregorianToJson(Gregorian instance) => <String, dynamic>{
  'year': instance.year,
  'month': instance.month,
  'day': instance.day,
  'date': instance.date,
};
