import 'package:json_annotation/json_annotation.dart';

import 'prayer_methods_data.dart';

part 'prayer_methods_response.g.dart';

@JsonSerializable()
class PrayerMethodsResponse {
  bool? success;
  String? service;
  PrayerMethodsData? data;
  DateTime? timestamp;

  PrayerMethodsResponse({
    this.success,
    this.service,
    this.data,
    this.timestamp,
  });

  factory PrayerMethodsResponse.fromJson(Map<String, dynamic> json) {
    return _$PrayerMethodsResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PrayerMethodsResponseToJson(this);
}
