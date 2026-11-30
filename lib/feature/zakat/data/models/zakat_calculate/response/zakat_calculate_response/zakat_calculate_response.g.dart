// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zakat_calculate_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ZakatCalculateResponse _$ZakatCalculateResponseFromJson(
  Map<String, dynamic> json,
) => ZakatCalculateResponse(
  success: json['success'] as bool?,
  service: json['service'] as String?,
  data: json['data'] == null
      ? null
      : ZakatCalculateData.fromJson(json['data'] as Map<String, dynamic>),
  timestamp: json['timestamp'] == null
      ? null
      : DateTime.parse(json['timestamp'] as String),
);

Map<String, dynamic> _$ZakatCalculateResponseToJson(
  ZakatCalculateResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'service': instance.service,
  'data': instance.data,
  'timestamp': instance.timestamp?.toIso8601String(),
};
