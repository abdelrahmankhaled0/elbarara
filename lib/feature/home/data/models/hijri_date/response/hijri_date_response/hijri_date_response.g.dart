// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hijri_date_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HijriDateResponse _$HijriDateResponseFromJson(Map<String, dynamic> json) =>
    HijriDateResponse(
      success: json['success'] as bool?,
      service: json['service'] as String?,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
      apiInfo: json['api_info'] == null
          ? null
          : ApiInfo.fromJson(json['api_info'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HijriDateResponseToJson(HijriDateResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'service': instance.service,
      'data': instance.data,
      'timestamp': instance.timestamp?.toIso8601String(),
      'api_info': instance.apiInfo,
    };
