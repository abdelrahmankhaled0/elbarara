import 'package:json_annotation/json_annotation.dart';

import 'new_moon.dart';

part 'moon_phases_data.g.dart';

@JsonSerializable()
class MoonPhasesData {
  @JsonKey(name: 'new_moons')
  List<NewMoon>? newMoons;

  MoonPhasesData({this.newMoons});

  factory MoonPhasesData.fromJson(Map<String, dynamic> json) {
    return _$MoonPhasesDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MoonPhasesDataToJson(this);
}
