// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'islamic_events_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IslamicEventsResponse _$IslamicEventsResponseFromJson(
  Map<String, dynamic> json,
) => IslamicEventsResponse(
  success: json['success'] as bool?,
  service: json['service'] as String?,
  data: json['data'] == null
      ? null
      : IslamicEventsData.fromJson(json['data'] as Map<String, dynamic>),
  timestamp: json['timestamp'] == null
      ? null
      : DateTime.parse(json['timestamp'] as String),
);

Map<String, dynamic> _$IslamicEventsResponseToJson(
  IslamicEventsResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'service': instance.service,
  'data': instance.data,
  'timestamp': instance.timestamp?.toIso8601String(),
};
