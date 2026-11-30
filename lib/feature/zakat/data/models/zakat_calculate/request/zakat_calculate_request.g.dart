// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zakat_calculate_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ZakatCalculateRequest _$ZakatCalculateRequestFromJson(
  Map<String, dynamic> json,
) => ZakatCalculateRequest(
  cash: (json['cash'] as num?)?.toDouble(),
  goldGrams: (json['gold_grams'] as num?)?.toDouble(),
  businessGoods: (json['business_goods'] as num?)?.toDouble(),
  liabilities: (json['liabilities'] as num?)?.toDouble(),
  currency: json['currency'] as String?,
);

Map<String, dynamic> _$ZakatCalculateRequestToJson(
  ZakatCalculateRequest instance,
) => <String, dynamic>{
  'cash': ?instance.cash,
  'gold_grams': ?instance.goldGrams,
  'business_goods': ?instance.businessGoods,
  'liabilities': ?instance.liabilities,
  'currency': ?instance.currency,
};
