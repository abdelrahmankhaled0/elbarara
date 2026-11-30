// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer_method.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrayerMethod _$PrayerMethodFromJson(Map<String, dynamic> json) => PrayerMethod(
  key: json['key'] as String?,
  name: json['name'] as String?,
  description: json['description'] as String?,
  fajrAngle: json['fajr_angle'] as String?,
  ishaAngle: json['isha_angle'] as String?,
  ishaDescription: json['isha_description'] as String?,
);

Map<String, dynamic> _$PrayerMethodToJson(PrayerMethod instance) =>
    <String, dynamic>{
      'key': instance.key,
      'name': instance.name,
      'description': instance.description,
      'fajr_angle': instance.fajrAngle,
      'isha_angle': instance.ishaAngle,
      'isha_description': instance.ishaDescription,
    };
