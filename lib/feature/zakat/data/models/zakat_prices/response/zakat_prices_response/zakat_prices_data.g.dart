// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zakat_prices_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ZakatPricesData _$ZakatPricesDataFromJson(Map<String, dynamic> json) =>
    ZakatPricesData(
      currency: json['currency'] as String?,
      goldPricePerGram: (json['gold_price_per_gram'] as num?)?.toDouble(),
      silverPricePerGram: (json['silver_price_per_gram'] as num?)?.toDouble(),
      nisabGoldValue: (json['nisab_gold_value'] as num?)?.toDouble(),
      nisabSilverValue: (json['nisab_silver_value'] as num?)?.toDouble(),
      nisabGoldGrams: (json['nisab_gold_grams'] as num?)?.toInt(),
      nisabSilverGrams: (json['nisab_silver_grams'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ZakatPricesDataToJson(ZakatPricesData instance) =>
    <String, dynamic>{
      'currency': instance.currency,
      'gold_price_per_gram': instance.goldPricePerGram,
      'silver_price_per_gram': instance.silverPricePerGram,
      'nisab_gold_value': instance.nisabGoldValue,
      'nisab_silver_value': instance.nisabSilverValue,
      'nisab_gold_grams': instance.nisabGoldGrams,
      'nisab_silver_grams': instance.nisabSilverGrams,
    };
