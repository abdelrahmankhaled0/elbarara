// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'surah_audio_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SurahAudioResponse _$SurahAudioResponseFromJson(Map<String, dynamic> json) =>
    SurahAudioResponse(
      success: json['success'] as bool?,
      service: json['service'] as String?,
      data: json['data'] == null
          ? null
          : SurahAudioData.fromJson(json['data'] as Map<String, dynamic>),
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$SurahAudioResponseToJson(SurahAudioResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'service': instance.service,
      'data': instance.data,
      'timestamp': instance.timestamp?.toIso8601String(),
    };
