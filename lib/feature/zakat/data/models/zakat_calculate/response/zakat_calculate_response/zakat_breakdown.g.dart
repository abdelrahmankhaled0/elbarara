// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zakat_breakdown.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ZakatBreakdown _$ZakatBreakdownFromJson(Map<String, dynamic> json) =>
    ZakatBreakdown(
      cash: (json['cash'] as num?)?.toDouble(),
      goldValue: (json['gold_value'] as num?)?.toDouble(),
      businessGoods: (json['business_goods'] as num?)?.toDouble(),
      grossWealth: (json['gross_wealth'] as num?)?.toDouble(),
      liabilities: (json['liabilities'] as num?)?.toDouble(),
      netZakatableWealth: (json['net_zakatable_wealth'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$ZakatBreakdownToJson(ZakatBreakdown instance) =>
    <String, dynamic>{
      'cash': instance.cash,
      'gold_value': instance.goldValue,
      'business_goods': instance.businessGoods,
      'gross_wealth': instance.grossWealth,
      'liabilities': instance.liabilities,
      'net_zakatable_wealth': instance.netZakatableWealth,
    };
