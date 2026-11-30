import 'package:json_annotation/json_annotation.dart';

part 'zakat_calculate_request.g.dart';

@JsonSerializable(includeIfNull: false)
class ZakatCalculateRequest {
  double? cash;
  @JsonKey(name: 'gold_grams')
  double? goldGrams;
  @JsonKey(name: 'business_goods')
  double? businessGoods;
  double? liabilities;
  String? currency;

  ZakatCalculateRequest({
    this.cash,
    this.goldGrams,
    this.businessGoods,
    this.liabilities,
    this.currency,
  });

  factory ZakatCalculateRequest.fromJson(Map<String, dynamic> json) {
    return _$ZakatCalculateRequestFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ZakatCalculateRequestToJson(this);
}
