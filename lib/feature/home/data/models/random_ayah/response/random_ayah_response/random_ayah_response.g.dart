// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'random_ayah_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RandomAyahResponse _$RandomAyahResponseFromJson(Map<String, dynamic> json) =>
    RandomAyahResponse(
      success: json['success'] as bool?,
      service: json['service'] as String?,
      data: json['data'] == null
          ? null
          : RandomAyahData.fromJson(json['data'] as Map<String, dynamic>),
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$RandomAyahResponseToJson(RandomAyahResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'service': instance.service,
      'data': instance.data,
      'timestamp': instance.timestamp?.toIso8601String(),
    };
