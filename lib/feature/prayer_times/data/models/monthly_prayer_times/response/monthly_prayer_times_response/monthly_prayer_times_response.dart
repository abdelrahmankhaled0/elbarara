import 'package:json_annotation/json_annotation.dart';

import 'monthly_prayer_times_data.dart';

part 'monthly_prayer_times_response.g.dart';

@JsonSerializable()
class MonthlyPrayerTimesResponse {
  bool? success;
  String? service;
  MonthlyPrayerTimesData? data;
  DateTime? timestamp;

  MonthlyPrayerTimesResponse({
    this.success,
    this.service,
    this.data,
    this.timestamp,
  });

  factory MonthlyPrayerTimesResponse.fromJson(Map<String, dynamic> json) {
    return _$MonthlyPrayerTimesResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MonthlyPrayerTimesResponseToJson(this);
}
