import 'package:json_annotation/json_annotation.dart';

import 'prayer_times_data.dart';

part 'prayer_times_response.g.dart';

@JsonSerializable()
class PrayerTimesResponse {
  bool? success;
  String? service;
  PrayerTimesData? data;
  DateTime? timestamp;

  PrayerTimesResponse({this.success, this.service, this.data, this.timestamp});

  factory PrayerTimesResponse.fromJson(Map<String, dynamic> json) {
    return _$PrayerTimesResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PrayerTimesResponseToJson(this);
}
