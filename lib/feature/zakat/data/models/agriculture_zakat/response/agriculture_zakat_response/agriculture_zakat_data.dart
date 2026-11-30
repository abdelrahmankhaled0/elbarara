import 'package:json_annotation/json_annotation.dart';

part 'agriculture_zakat_data.g.dart';

@JsonSerializable()
class AgricultureZakatData {
  double? value;
  @JsonKey(name: 'water_source')
  String? waterSource;
  String? rate;
  @JsonKey(name: 'zakat_due')
  double? zakatDue;

  AgricultureZakatData({
    this.value,
    this.waterSource,
    this.rate,
    this.zakatDue,
  });

  factory AgricultureZakatData.fromJson(Map<String, dynamic> json) {
    return _$AgricultureZakatDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AgricultureZakatDataToJson(this);
}
