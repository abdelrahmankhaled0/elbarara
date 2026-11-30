// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hadith_collections_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HadithCollectionsResponse _$HadithCollectionsResponseFromJson(
  Map<String, dynamic> json,
) => HadithCollectionsResponse(
  success: json['success'] as bool?,
  service: json['service'] as String?,
  data: json['data'] == null
      ? null
      : HadithCollectionsData.fromJson(json['data'] as Map<String, dynamic>),
  timestamp: json['timestamp'] == null
      ? null
      : DateTime.parse(json['timestamp'] as String),
);

Map<String, dynamic> _$HadithCollectionsResponseToJson(
  HadithCollectionsResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'service': instance.service,
  'data': instance.data,
  'timestamp': instance.timestamp?.toIso8601String(),
};
