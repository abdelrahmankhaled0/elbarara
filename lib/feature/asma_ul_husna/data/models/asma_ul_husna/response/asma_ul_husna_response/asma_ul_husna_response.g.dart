// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asma_ul_husna_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AsmaUlHusnaResponse _$AsmaUlHusnaResponseFromJson(Map<String, dynamic> json) =>
    AsmaUlHusnaResponse(
      success: json['success'] as bool?,
      service: json['service'] as String?,
      data: json['data'] == null
          ? null
          : AsmaUlHusnaData.fromJson(json['data'] as Map<String, dynamic>),
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$AsmaUlHusnaResponseToJson(
  AsmaUlHusnaResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'service': instance.service,
  'data': instance.data,
  'timestamp': instance.timestamp?.toIso8601String(),
};
