// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_duas_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllDuasResponse _$AllDuasResponseFromJson(Map<String, dynamic> json) =>
    AllDuasResponse(
      success: json['success'] as bool?,
      service: json['service'] as String?,
      data: json['data'] == null
          ? null
          : AllDuasData.fromJson(json['data'] as Map<String, dynamic>),
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$AllDuasResponseToJson(AllDuasResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'service': instance.service,
      'data': instance.data,
      'timestamp': instance.timestamp?.toIso8601String(),
    };
