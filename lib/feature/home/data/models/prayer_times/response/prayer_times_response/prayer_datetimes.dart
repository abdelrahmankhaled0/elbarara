import 'package:json_annotation/json_annotation.dart';

part 'prayer_datetimes.g.dart';

@JsonSerializable()
class PrayerDatetimes {
  DateTime? imsak;
  DateTime? fajr;
  DateTime? sunrise;
  DateTime? dhuhr;
  DateTime? asr;
  DateTime? maghrib;
  DateTime? isha;

  PrayerDatetimes({
    this.imsak,
    this.fajr,
    this.sunrise,
    this.dhuhr,
    this.asr,
    this.maghrib,
    this.isha,
  });

  factory PrayerDatetimes.fromJson(Map<String, dynamic> json) {
    return _$PrayerDatetimesFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PrayerDatetimesToJson(this);
}
