import 'package:json_annotation/json_annotation.dart';

import 'expected_crescent.dart';

part 'new_moon.g.dart';

@JsonSerializable()
class NewMoon {
  @JsonKey(name: 'expected_crescent')
  ExpectedCrescent? expectedCrescent;

  NewMoon({this.expectedCrescent});

  factory NewMoon.fromJson(Map<String, dynamic> json) {
    return _$NewMoonFromJson(json);
  }

  Map<String, dynamic> toJson() => _$NewMoonToJson(this);
}
