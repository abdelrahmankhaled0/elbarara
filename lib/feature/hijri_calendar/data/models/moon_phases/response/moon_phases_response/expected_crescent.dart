import 'package:json_annotation/json_annotation.dart';

part 'expected_crescent.g.dart';

@JsonSerializable()
class ExpectedCrescent {
  String? date;
  @JsonKey(name: 'hijri_month_starting')
  String? hijriMonthStarting;

  ExpectedCrescent({this.date, this.hijriMonthStarting});

  factory ExpectedCrescent.fromJson(Map<String, dynamic> json) {
    return _$ExpectedCrescentFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ExpectedCrescentToJson(this);
}
