import 'package:json_annotation/json_annotation.dart';

part 'gregorian.g.dart';

@JsonSerializable()
class Gregorian {
  int? year;
  int? month;
  int? day;
  String? date;

  Gregorian({this.year, this.month, this.day, this.date});

  factory Gregorian.fromJson(Map<String, dynamic> json) {
    return _$GregorianFromJson(json);
  }

  Map<String, dynamic> toJson() => _$GregorianToJson(this);
}
