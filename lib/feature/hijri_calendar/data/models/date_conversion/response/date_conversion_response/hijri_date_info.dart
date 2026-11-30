import 'package:json_annotation/json_annotation.dart';

part 'hijri_date_info.g.dart';

@JsonSerializable()
class HijriDateInfo {
  String? date;
  int? day;
  int? month;
  @JsonKey(name: 'month_name_arabic')
  String? monthNameArabic;
  int? year;
  @JsonKey(name: 'days_in_month')
  int? daysInMonth;

  HijriDateInfo({
    this.date,
    this.day,
    this.month,
    this.monthNameArabic,
    this.year,
    this.daysInMonth,
  });

  factory HijriDateInfo.fromJson(Map<String, dynamic> json) {
    return _$HijriDateInfoFromJson(json);
  }

  Map<String, dynamic> toJson() => _$HijriDateInfoToJson(this);
}
