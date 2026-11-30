// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agriculture_zakat_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgricultureZakatRequest _$AgricultureZakatRequestFromJson(
  Map<String, dynamic> json,
) => AgricultureZakatRequest(
  value: (json['value'] as num?)?.toDouble(),
  waterSource: json['water_source'] as String?,
);

Map<String, dynamic> _$AgricultureZakatRequestToJson(
  AgricultureZakatRequest instance,
) => <String, dynamic>{
  'value': ?instance.value,
  'water_source': ?instance.waterSource,
};
