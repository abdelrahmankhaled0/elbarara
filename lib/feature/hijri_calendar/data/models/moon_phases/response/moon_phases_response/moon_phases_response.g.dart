// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moon_phases_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MoonPhasesResponse _$MoonPhasesResponseFromJson(Map<String, dynamic> json) =>
    MoonPhasesResponse(
      success: json['success'] as bool?,
      service: json['service'] as String?,
      data: json['data'] == null
          ? null
          : MoonPhasesData.fromJson(json['data'] as Map<String, dynamic>),
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$MoonPhasesResponseToJson(MoonPhasesResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'service': instance.service,
      'data': instance.data,
      'timestamp': instance.timestamp?.toIso8601String(),
    };
