import 'package:json_annotation/json_annotation.dart';

part 'zakat_breakdown.g.dart';

@JsonSerializable()
class ZakatBreakdown {
  double? cash;
  @JsonKey(name: 'gold_value')
  double? goldValue;
  @JsonKey(name: 'business_goods')
  double? businessGoods;
  @JsonKey(name: 'gross_wealth')
  double? grossWealth;
  double? liabilities;
  @JsonKey(name: 'net_zakatable_wealth')
  double? netZakatableWealth;

  ZakatBreakdown({
    this.cash,
    this.goldValue,
    this.businessGoods,
    this.grossWealth,
    this.liabilities,
    this.netZakatableWealth,
  });

  factory ZakatBreakdown.fromJson(Map<String, dynamic> json) {
    return _$ZakatBreakdownFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ZakatBreakdownToJson(this);
}
