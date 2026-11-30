// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'monthly_prayer_times_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MonthlyPrayerTimesResponse _$MonthlyPrayerTimesResponseFromJson(
  Map<String, dynamic> json,
) => MonthlyPrayerTimesResponse(
  success: json['success'] as bool?,
  service: json['service'] as String?,
  data: json['data'] == null
      ? null
      : MonthlyPrayerTimesData.fromJson(json['data'] as Map<String, dynamic>),
  timestamp: json['timestamp'] == null
      ? null
      : DateTime.parse(json['timestamp'] as String),
);

Map<String, dynamic> _$MonthlyPrayerTimesResponseToJson(
  MonthlyPrayerTimesResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'service': instance.service,
  'data': instance.data,
  'timestamp': instance.timestamp?.toIso8601String(),
};
