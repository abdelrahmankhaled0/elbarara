// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'surah_mutashabihat_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SurahMutashabihatResponse _$SurahMutashabihatResponseFromJson(
  Map<String, dynamic> json,
) => SurahMutashabihatResponse(
  success: json['success'] as bool?,
  service: json['service'] as String?,
  data: json['data'] == null
      ? null
      : SurahMutashabihatData.fromJson(json['data'] as Map<String, dynamic>),
  timestamp: json['timestamp'] == null
      ? null
      : DateTime.parse(json['timestamp'] as String),
);

Map<String, dynamic> _$SurahMutashabihatResponseToJson(
  SurahMutashabihatResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'service': instance.service,
  'data': instance.data,
  'timestamp': instance.timestamp?.toIso8601String(),
};
