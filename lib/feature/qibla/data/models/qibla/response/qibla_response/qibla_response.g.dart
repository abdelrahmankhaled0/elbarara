// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qibla_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QiblaResponse _$QiblaResponseFromJson(Map<String, dynamic> json) =>
    QiblaResponse(
      success: json['success'] as bool?,
      service: json['service'] as String?,
      data: json['data'] == null
          ? null
          : QiblaData.fromJson(json['data'] as Map<String, dynamic>),
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$QiblaResponseToJson(QiblaResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'service': instance.service,
      'data': instance.data,
      'timestamp': instance.timestamp?.toIso8601String(),
    };
