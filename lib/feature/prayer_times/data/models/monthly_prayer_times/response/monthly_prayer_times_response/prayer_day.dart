import 'package:json_annotation/json_annotation.dart';

import 'package:elbarara/feature/home/data/models/prayer_times/response/prayer_times_response/prayer_datetimes.dart';
import 'package:elbarara/feature/home/data/models/prayer_times/response/prayer_times_response/prayer_times.dart';

part 'prayer_day.g.dart';

@JsonSerializable()
class PrayerDay {
  String? date;
  int? day;
  @JsonKey(name: 'day_name')
  String? dayName;
  @JsonKey(name: 'prayer_times')
  PrayerTimes? prayerTimes;
  @JsonKey(name: 'prayer_datetimes')
  PrayerDatetimes? prayerDatetimes;

  PrayerDay({
    this.date,
    this.day,
    this.dayName,
    this.prayerTimes,
    this.prayerDatetimes,
  });

  factory PrayerDay.fromJson(Map<String, dynamic> json) {
    return _$PrayerDayFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PrayerDayToJson(this);
}
