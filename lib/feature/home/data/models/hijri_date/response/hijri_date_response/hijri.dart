import 'package:json_annotation/json_annotation.dart';

part 'hijri.g.dart';

@JsonSerializable()
class Hijri {
  int? year;
  int? month;
  int? day;
  @JsonKey(name: 'month_name')
  String? monthName;
  @JsonKey(name: 'month_arabic')
  String? monthArabic;
  @JsonKey(name: 'days_in_month')
  int? daysInMonth;
  @JsonKey(name: 'date_formatted')
  String? dateFormatted;
  @JsonKey(name: 'month_note')
  dynamic monthNote;
  @JsonKey(name: 'is_sacred_month')
  bool? isSacredMonth;

  Hijri({
    this.year,
    this.month,
    this.day,
    this.monthName,
    this.monthArabic,
    this.daysInMonth,
    this.dateFormatted,
    this.monthNote,
    this.isSacredMonth,
  });

  factory Hijri.fromJson(Map<String, dynamic> json) => _$HijriFromJson(json);

  Map<String, dynamic> toJson() => _$HijriToJson(this);
}
