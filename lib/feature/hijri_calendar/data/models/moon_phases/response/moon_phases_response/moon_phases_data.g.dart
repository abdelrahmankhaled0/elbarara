// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moon_phases_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MoonPhasesData _$MoonPhasesDataFromJson(Map<String, dynamic> json) =>
    MoonPhasesData(
      newMoons: (json['new_moons'] as List<dynamic>?)
          ?.map((e) => NewMoon.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MoonPhasesDataToJson(MoonPhasesData instance) =>
    <String, dynamic>{'new_moons': instance.newMoons};
