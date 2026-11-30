import 'package:json_annotation/json_annotation.dart';

import 'package:elbarara/feature/hijri_calendar/data/models/date_conversion/response/date_conversion_response/date_conversion_data.dart';

import 'islamic_event.dart';

part 'islamic_events_data.g.dart';

@JsonSerializable()
class IslamicEventsData {
  @JsonKey(name: 'current_hijri_date')
  DateConversionData? currentHijriDate;
  List<IslamicEvent>? events;

  IslamicEventsData({this.currentHijriDate, this.events});

  factory IslamicEventsData.fromJson(Map<String, dynamic> json) {
    return _$IslamicEventsDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$IslamicEventsDataToJson(this);
}
