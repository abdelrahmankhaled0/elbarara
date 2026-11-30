// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ayah_mutashabihat_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AyahMutashabihatResponse _$AyahMutashabihatResponseFromJson(
  Map<String, dynamic> json,
) => AyahMutashabihatResponse(
  success: json['success'] as bool?,
  service: json['service'] as String?,
  data: json['data'] == null
      ? null
      : MutashabihVerse.fromJson(json['data'] as Map<String, dynamic>),
  timestamp: json['timestamp'] == null
      ? null
      : DateTime.parse(json['timestamp'] as String),
);

Map<String, dynamic> _$AyahMutashabihatResponseToJson(
  AyahMutashabihatResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'service': instance.service,
  'data': instance.data,
  'timestamp': instance.timestamp?.toIso8601String(),
};
