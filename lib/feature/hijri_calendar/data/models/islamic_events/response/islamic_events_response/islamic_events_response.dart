import 'package:json_annotation/json_annotation.dart';

import 'islamic_events_data.dart';

part 'islamic_events_response.g.dart';

@JsonSerializable()
class IslamicEventsResponse {
  bool? success;
  String? service;
  IslamicEventsData? data;
  DateTime? timestamp;

  IslamicEventsResponse({
    this.success,
    this.service,
    this.data,
    this.timestamp,
  });

  factory IslamicEventsResponse.fromJson(Map<String, dynamic> json) {
    return _$IslamicEventsResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$IslamicEventsResponseToJson(this);
}
