import 'package:json_annotation/json_annotation.dart';

part 'qibla_data.g.dart';

@JsonSerializable()
class QiblaData {
  @JsonKey(name: 'qibla_direction')
  double? qiblaDirection;
  @JsonKey(name: 'compass_bearing')
  String? compassBearing;
  @JsonKey(name: 'distance_km')
  double? distanceKm;

  QiblaData({this.qiblaDirection, this.compassBearing, this.distanceKm});

  factory QiblaData.fromJson(Map<String, dynamic> json) {
    return _$QiblaDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$QiblaDataToJson(this);
}
