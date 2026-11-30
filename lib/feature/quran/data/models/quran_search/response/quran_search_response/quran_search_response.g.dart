// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quran_search_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuranSearchResponse _$QuranSearchResponseFromJson(Map<String, dynamic> json) =>
    QuranSearchResponse(
      success: json['success'] as bool?,
      service: json['service'] as String?,
      data: json['data'] == null
          ? null
          : QuranSearchData.fromJson(json['data'] as Map<String, dynamic>),
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$QuranSearchResponseToJson(
  QuranSearchResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'service': instance.service,
  'data': instance.data,
  'timestamp': instance.timestamp?.toIso8601String(),
};
