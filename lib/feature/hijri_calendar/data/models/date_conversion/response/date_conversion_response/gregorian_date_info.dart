import 'package:json_annotation/json_annotation.dart';

part 'gregorian_date_info.g.dart';

@JsonSerializable()
class GregorianDateInfo {
  String? date;
  int? day;
  int? month;
  int? year;
  @JsonKey(name: 'day_of_week')
  String? dayOfWeek;

  GregorianDateInfo({
    this.date,
    this.day,
    this.month,
    this.year,
    this.dayOfWeek,
  });

  factory GregorianDateInfo.fromJson(Map<String, dynamic> json) {
    return _$GregorianDateInfoFromJson(json);
  }

  Map<String, dynamic> toJson() => _$GregorianDateInfoToJson(this);
}
