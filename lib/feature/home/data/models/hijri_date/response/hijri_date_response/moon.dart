import 'package:json_annotation/json_annotation.dart';

part 'moon.g.dart';

@JsonSerializable()
class Moon {
  @JsonKey(name: 'calculated_at')
  DateTime? calculatedAt;
  @JsonKey(name: 'age_days')
  double? ageDays;
  String? phase;
  @JsonKey(name: 'illumination_pct')
  String? illuminationPct;
  @JsonKey(name: 'crescent_visibility')
  String? crescentVisibility;
  @JsonKey(name: 'crescent_note')
  String? crescentNote;
  @JsonKey(name: 'last_new_moon')
  String? lastNewMoon;
  @JsonKey(name: 'next_new_moon')
  String? nextNewMoon;
  @JsonKey(name: 'last_new_moon_utc')
  DateTime? lastNewMoonUtc;
  @JsonKey(name: 'next_new_moon_utc')
  DateTime? nextNewMoonUtc;

  Moon({
    this.calculatedAt,
    this.ageDays,
    this.phase,
    this.illuminationPct,
    this.crescentVisibility,
    this.crescentNote,
    this.lastNewMoon,
    this.nextNewMoon,
    this.lastNewMoonUtc,
    this.nextNewMoonUtc,
  });

  factory Moon.fromJson(Map<String, dynamic> json) => _$MoonFromJson(json);

  Map<String, dynamic> toJson() => _$MoonToJson(this);
}
