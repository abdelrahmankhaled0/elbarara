// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moon.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Moon _$MoonFromJson(Map<String, dynamic> json) => Moon(
  calculatedAt: json['calculated_at'] == null
      ? null
      : DateTime.parse(json['calculated_at'] as String),
  ageDays: (json['age_days'] as num?)?.toDouble(),
  phase: json['phase'] as String?,
  illuminationPct: json['illumination_pct'] as String?,
  crescentVisibility: json['crescent_visibility'] as String?,
  crescentNote: json['crescent_note'] as String?,
  lastNewMoon: json['last_new_moon'] as String?,
  nextNewMoon: json['next_new_moon'] as String?,
  lastNewMoonUtc: json['last_new_moon_utc'] == null
      ? null
      : DateTime.parse(json['last_new_moon_utc'] as String),
  nextNewMoonUtc: json['next_new_moon_utc'] == null
      ? null
      : DateTime.parse(json['next_new_moon_utc'] as String),
);

Map<String, dynamic> _$MoonToJson(Moon instance) => <String, dynamic>{
  'calculated_at': instance.calculatedAt?.toIso8601String(),
  'age_days': instance.ageDays,
  'phase': instance.phase,
  'illumination_pct': instance.illuminationPct,
  'crescent_visibility': instance.crescentVisibility,
  'crescent_note': instance.crescentNote,
  'last_new_moon': instance.lastNewMoon,
  'next_new_moon': instance.nextNewMoon,
  'last_new_moon_utc': instance.lastNewMoonUtc?.toIso8601String(),
  'next_new_moon_utc': instance.nextNewMoonUtc?.toIso8601String(),
};
