// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agriculture_zakat_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgricultureZakatData _$AgricultureZakatDataFromJson(
  Map<String, dynamic> json,
) => AgricultureZakatData(
  value: (json['value'] as num?)?.toDouble(),
  waterSource: json['water_source'] as String?,
  rate: json['rate'] as String?,
  zakatDue: (json['zakat_due'] as num?)?.toDouble(),
);

Map<String, dynamic> _$AgricultureZakatDataToJson(
  AgricultureZakatData instance,
) => <String, dynamic>{
  'value': instance.value,
  'water_source': instance.waterSource,
  'rate': instance.rate,
  'zakat_due': instance.zakatDue,
};
