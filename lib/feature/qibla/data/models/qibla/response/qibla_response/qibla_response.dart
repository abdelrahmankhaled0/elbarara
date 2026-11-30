import 'package:json_annotation/json_annotation.dart';

import 'qibla_data.dart';

part 'qibla_response.g.dart';

@JsonSerializable()
class QiblaResponse {
  bool? success;
  String? service;
  QiblaData? data;
  DateTime? timestamp;

  QiblaResponse({this.success, this.service, this.data, this.timestamp});

  factory QiblaResponse.fromJson(Map<String, dynamic> json) {
    return _$QiblaResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$QiblaResponseToJson(this);
}
