import 'package:json_annotation/json_annotation.dart';

import 'prayer_method.dart';

part 'prayer_methods_data.g.dart';

@JsonSerializable()
class PrayerMethodsData {
  @JsonKey(name: 'default_method')
  String? defaultMethod;
  List<PrayerMethod>? methods;

  PrayerMethodsData({this.defaultMethod, this.methods});

  factory PrayerMethodsData.fromJson(Map<String, dynamic> json) {
    return _$PrayerMethodsDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PrayerMethodsDataToJson(this);
}
