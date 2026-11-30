// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer_methods_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrayerMethodsData _$PrayerMethodsDataFromJson(Map<String, dynamic> json) =>
    PrayerMethodsData(
      defaultMethod: json['default_method'] as String?,
      methods: (json['methods'] as List<dynamic>?)
          ?.map((e) => PrayerMethod.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PrayerMethodsDataToJson(PrayerMethodsData instance) =>
    <String, dynamic>{
      'default_method': instance.defaultMethod,
      'methods': instance.methods,
    };
