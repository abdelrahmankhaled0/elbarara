import 'package:json_annotation/json_annotation.dart';

import 'gregorian.dart';
import 'hijri.dart';
import 'moon.dart';

part 'data.g.dart';

@JsonSerializable()
class Data {
  Gregorian? gregorian;
  Hijri? hijri;
  Moon? moon;
  String? disclaimer;
  String? timezone;

  Data({this.gregorian, this.hijri, this.moon, this.disclaimer, this.timezone});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
