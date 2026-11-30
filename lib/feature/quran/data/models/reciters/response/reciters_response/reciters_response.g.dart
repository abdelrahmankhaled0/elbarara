// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reciters_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecitersResponse _$RecitersResponseFromJson(Map<String, dynamic> json) =>
    RecitersResponse(
      success: json['success'] as bool?,
      service: json['service'] as String?,
      data: json['data'] == null
          ? null
          : RecitersData.fromJson(json['data'] as Map<String, dynamic>),
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$RecitersResponseToJson(RecitersResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'service': instance.service,
      'data': instance.data,
      'timestamp': instance.timestamp?.toIso8601String(),
    };
