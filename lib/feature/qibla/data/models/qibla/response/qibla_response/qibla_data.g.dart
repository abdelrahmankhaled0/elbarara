// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qibla_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QiblaData _$QiblaDataFromJson(Map<String, dynamic> json) => QiblaData(
  qiblaDirection: (json['qibla_direction'] as num?)?.toDouble(),
  compassBearing: json['compass_bearing'] as String?,
  distanceKm: (json['distance_km'] as num?)?.toDouble(),
);

Map<String, dynamic> _$QiblaDataToJson(QiblaData instance) => <String, dynamic>{
  'qibla_direction': instance.qiblaDirection,
  'compass_bearing': instance.compassBearing,
  'distance_km': instance.distanceKm,
};
