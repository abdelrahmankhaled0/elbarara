import 'package:json_annotation/json_annotation.dart';

import 'ramadan_day.dart';

part 'ramadan_data.g.dart';

@JsonSerializable()
class RamadanData {
  int? year;
  @JsonKey(name: 'hijri_year')
  int? hijriYear;
  @JsonKey(name: 'ramadan_start')
  String? ramadanStart;
  @JsonKey(name: 'ramadan_end')
  String? ramadanEnd;
  @JsonKey(name: 'ramadan_days')
  int? ramadanDays;
  List<RamadanDay>? days;

  RamadanData({
    this.year,
    this.hijriYear,
    this.ramadanStart,
    this.ramadanEnd,
    this.ramadanDays,
    this.days,
  });

  factory RamadanData.fromJson(Map<String, dynamic> json) {
    return _$RamadanDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RamadanDataToJson(this);
}
