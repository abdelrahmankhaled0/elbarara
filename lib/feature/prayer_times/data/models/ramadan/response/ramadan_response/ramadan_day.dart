import 'package:json_annotation/json_annotation.dart';

part 'ramadan_day.g.dart';

@JsonSerializable()
class RamadanDay {
  int? day;
  String? date;
  @JsonKey(name: 'hijri_date')
  String? hijriDate;
  String? third;
  String? fajr;
  String? sunrise;
  String? dhuhr;
  String? asr;
  String? maghrib;
  String? isha;

  RamadanDay({
    this.day,
    this.date,
    this.hijriDate,
    this.third,
    this.fajr,
    this.sunrise,
    this.dhuhr,
    this.asr,
    this.maghrib,
    this.isha,
  });

  factory RamadanDay.fromJson(Map<String, dynamic> json) {
    return _$RamadanDayFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RamadanDayToJson(this);
}
