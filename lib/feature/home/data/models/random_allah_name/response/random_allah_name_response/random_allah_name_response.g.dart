// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'random_allah_name_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RandomAllahNameResponse _$RandomAllahNameResponseFromJson(
  Map<String, dynamic> json,
) => RandomAllahNameResponse(
  success: json['success'] as bool?,
  service: json['service'] as String?,
  data: json['data'] == null
      ? null
      : AllahNameData.fromJson(json['data'] as Map<String, dynamic>),
  timestamp: json['timestamp'] == null
      ? null
      : DateTime.parse(json['timestamp'] as String),
);

Map<String, dynamic> _$RandomAllahNameResponseToJson(
  RandomAllahNameResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'service': instance.service,
  'data': instance.data,
  'timestamp': instance.timestamp?.toIso8601String(),
};
