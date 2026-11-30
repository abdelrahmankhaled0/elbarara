// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  gregorian: json['gregorian'] == null
      ? null
      : Gregorian.fromJson(json['gregorian'] as Map<String, dynamic>),
  hijri: json['hijri'] == null
      ? null
      : Hijri.fromJson(json['hijri'] as Map<String, dynamic>),
  moon: json['moon'] == null
      ? null
      : Moon.fromJson(json['moon'] as Map<String, dynamic>),
  disclaimer: json['disclaimer'] as String?,
  timezone: json['timezone'] as String?,
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'gregorian': instance.gregorian,
  'hijri': instance.hijri,
  'moon': instance.moon,
  'disclaimer': instance.disclaimer,
  'timezone': instance.timezone,
};
