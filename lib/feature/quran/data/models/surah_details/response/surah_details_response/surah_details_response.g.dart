// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'surah_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SurahDetailsResponse _$SurahDetailsResponseFromJson(
  Map<String, dynamic> json,
) => SurahDetailsResponse(
  success: json['success'] as bool?,
  service: json['service'] as String?,
  data: json['data'] == null
      ? null
      : SurahDetailsData.fromJson(json['data'] as Map<String, dynamic>),
  timestamp: json['timestamp'] == null
      ? null
      : DateTime.parse(json['timestamp'] as String),
);

Map<String, dynamic> _$SurahDetailsResponseToJson(
  SurahDetailsResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'service': instance.service,
  'data': instance.data,
  'timestamp': instance.timestamp?.toIso8601String(),
};
