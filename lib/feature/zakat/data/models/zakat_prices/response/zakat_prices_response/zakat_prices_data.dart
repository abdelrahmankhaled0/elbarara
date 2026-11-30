import 'package:json_annotation/json_annotation.dart';

part 'zakat_prices_data.g.dart';

@JsonSerializable()
class ZakatPricesData {
  String? currency;
  @JsonKey(name: 'gold_price_per_gram')
  double? goldPricePerGram;
  @JsonKey(name: 'silver_price_per_gram')
  double? silverPricePerGram;
  @JsonKey(name: 'nisab_gold_value')
  double? nisabGoldValue;
  @JsonKey(name: 'nisab_silver_value')
  double? nisabSilverValue;
  @JsonKey(name: 'nisab_gold_grams')
  int? nisabGoldGrams;
  @JsonKey(name: 'nisab_silver_grams')
  int? nisabSilverGrams;

  ZakatPricesData({
    this.currency,
    this.goldPricePerGram,
    this.silverPricePerGram,
    this.nisabGoldValue,
    this.nisabSilverValue,
    this.nisabGoldGrams,
    this.nisabSilverGrams,
  });

  factory ZakatPricesData.fromJson(Map<String, dynamic> json) {
    return _$ZakatPricesDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ZakatPricesDataToJson(this);
}
