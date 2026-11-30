import 'package:json_annotation/json_annotation.dart';

part 'islamic_event.g.dart';

@JsonSerializable()
class IslamicEvent {
  int? month;
  int? day;
  String? name;
  String? description;

  IslamicEvent({this.month, this.day, this.name, this.description});

  factory IslamicEvent.fromJson(Map<String, dynamic> json) {
    return _$IslamicEventFromJson(json);
  }

  Map<String, dynamic> toJson() => _$IslamicEventToJson(this);
}
