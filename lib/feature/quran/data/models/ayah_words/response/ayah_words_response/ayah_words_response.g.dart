// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ayah_words_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AyahWordsResponse _$AyahWordsResponseFromJson(Map<String, dynamic> json) =>
    AyahWordsResponse(
      success: json['success'] as bool?,
      service: json['service'] as String?,
      data: json['data'] == null
          ? null
          : AyahWordsData.fromJson(json['data'] as Map<String, dynamic>),
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$AyahWordsResponseToJson(AyahWordsResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'service': instance.service,
      'data': instance.data,
      'timestamp': instance.timestamp?.toIso8601String(),
    };
