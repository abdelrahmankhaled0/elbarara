// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tafsir_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TafsirResponse _$TafsirResponseFromJson(Map<String, dynamic> json) =>
    TafsirResponse(
      success: json['success'] as bool?,
      service: json['service'] as String?,
      data: json['data'] == null
          ? null
          : TafsirData.fromJson(json['data'] as Map<String, dynamic>),
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$TafsirResponseToJson(TafsirResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'service': instance.service,
      'data': instance.data,
      'timestamp': instance.timestamp?.toIso8601String(),
    };
