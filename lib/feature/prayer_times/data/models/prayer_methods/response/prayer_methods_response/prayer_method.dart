import 'package:json_annotation/json_annotation.dart';

part 'prayer_method.g.dart';

@JsonSerializable()
class PrayerMethod {
  String? key;
  String? name;
  String? description;
  @JsonKey(name: 'fajr_angle')
  String? fajrAngle;
  @JsonKey(name: 'isha_angle')
  String? ishaAngle;
  @JsonKey(name: 'isha_description')
  String? ishaDescription;

  PrayerMethod({
    this.key,
    this.name,
    this.description,
    this.fajrAngle,
    this.ishaAngle,
    this.ishaDescription,
  });

  factory PrayerMethod.fromJson(Map<String, dynamic> json) {
    return _$PrayerMethodFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PrayerMethodToJson(this);
}
