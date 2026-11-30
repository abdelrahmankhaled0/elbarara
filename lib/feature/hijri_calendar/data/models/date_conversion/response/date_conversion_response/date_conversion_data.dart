import 'package:json_annotation/json_annotation.dart';

import 'gregorian_date_info.dart';
import 'hijri_date_info.dart';

part 'date_conversion_data.g.dart';

@JsonSerializable()
class DateConversionData {
  HijriDateInfo? hijri;
  GregorianDateInfo? gregorian;

  DateConversionData({this.hijri, this.gregorian});

  factory DateConversionData.fromJson(Map<String, dynamic> json) {
    return _$DateConversionDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DateConversionDataToJson(this);
}
