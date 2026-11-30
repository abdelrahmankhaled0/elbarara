import 'package:json_annotation/json_annotation.dart';

import 'zakat_breakdown.dart';

part 'zakat_calculate_data.g.dart';

@JsonSerializable()
class ZakatCalculateData {
  @JsonKey(name: 'zakat_due')
  double? zakatDue;
  @JsonKey(name: 'above_nisab')
  bool? aboveNisab;
  @JsonKey(name: 'nisab_value')
  double? nisabValue;
  String? rate;
  ZakatBreakdown? breakdown;

  ZakatCalculateData({
    this.zakatDue,
    this.aboveNisab,
    this.nisabValue,
    this.rate,
    this.breakdown,
  });

  factory ZakatCalculateData.fromJson(Map<String, dynamic> json) {
    return _$ZakatCalculateDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ZakatCalculateDataToJson(this);
}
