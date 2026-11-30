import 'package:json_annotation/json_annotation.dart';

import 'current_status.dart';
import 'prayer_datetimes.dart';
import 'prayer_times.dart';

part 'prayer_times_data.g.dart';

@JsonSerializable()
class PrayerTimesData {
  String? date;
  String? timezone;
  @JsonKey(name: 'calculation_method')
  String? calculationMethod;
  String? madhab;
  @JsonKey(name: 'prayer_times')
  PrayerTimes? prayerTimes;
  @JsonKey(name: 'prayer_datetimes')
  PrayerDatetimes? prayerDatetimes;
  @JsonKey(name: 'current_status')
  CurrentStatus? currentStatus;

  PrayerTimesData({
    this.date,
    this.timezone,
    this.calculationMethod,
    this.madhab,
    this.prayerTimes,
    this.prayerDatetimes,
    this.currentStatus,
  });

  factory PrayerTimesData.fromJson(Map<String, dynamic> json) {
    return _$PrayerTimesDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PrayerTimesDataToJson(this);
}
