import 'package:json_annotation/json_annotation.dart';

part 'prayer_times.g.dart';

@JsonSerializable()
class PrayerTimes {
  String? imsak;
  String? fajr;
  String? sunrise;
  String? dhuhr;
  String? asr;
  String? maghrib;
  String? isha;

  PrayerTimes({
    this.imsak,
    this.fajr,
    this.sunrise,
    this.dhuhr,
    this.asr,
    this.maghrib,
    this.isha,
  });

  factory PrayerTimes.fromJson(Map<String, dynamic> json) {
    return _$PrayerTimesFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PrayerTimesToJson(this);
}
