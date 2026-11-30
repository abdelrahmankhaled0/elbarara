import 'package:json_annotation/json_annotation.dart';

import 'prayer_day.dart';

part 'monthly_prayer_times_data.g.dart';

@JsonSerializable()
class MonthlyPrayerTimesData {
  String? timezone;
  int? month;
  int? year;
  @JsonKey(name: 'calculation_method')
  String? calculationMethod;
  List<PrayerDay>? days;

  MonthlyPrayerTimesData({
    this.timezone,
    this.month,
    this.year,
    this.calculationMethod,
    this.days,
  });

  factory MonthlyPrayerTimesData.fromJson(Map<String, dynamic> json) {
    return _$MonthlyPrayerTimesDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MonthlyPrayerTimesDataToJson(this);
}
