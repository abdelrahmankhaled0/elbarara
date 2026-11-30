import 'package:json_annotation/json_annotation.dart';

part 'current_status.g.dart';

@JsonSerializable()
class CurrentStatus {
  @JsonKey(name: 'current_prayer')
  String? currentPrayer;
  @JsonKey(name: 'next_prayer')
  String? nextPrayer;
  @JsonKey(name: 'time_until_next')
  String? timeUntilNext;
  @JsonKey(name: 'minutes_until_next')
  int? minutesUntilNext;

  CurrentStatus({
    this.currentPrayer,
    this.nextPrayer,
    this.timeUntilNext,
    this.minutesUntilNext,
  });

  factory CurrentStatus.fromJson(Map<String, dynamic> json) {
    return _$CurrentStatusFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CurrentStatusToJson(this);
}
