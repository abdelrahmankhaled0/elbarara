// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zakat_calculate_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ZakatCalculateData _$ZakatCalculateDataFromJson(Map<String, dynamic> json) =>
    ZakatCalculateData(
      zakatDue: (json['zakat_due'] as num?)?.toDouble(),
      aboveNisab: json['above_nisab'] as bool?,
      nisabValue: (json['nisab_value'] as num?)?.toDouble(),
      rate: json['rate'] as String?,
      breakdown: json['breakdown'] == null
          ? null
          : ZakatBreakdown.fromJson(json['breakdown'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ZakatCalculateDataToJson(ZakatCalculateData instance) =>
    <String, dynamic>{
      'zakat_due': instance.zakatDue,
      'above_nisab': instance.aboveNisab,
      'nisab_value': instance.nisabValue,
      'rate': instance.rate,
      'breakdown': instance.breakdown,
    };
