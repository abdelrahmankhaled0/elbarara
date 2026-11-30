import 'package:json_annotation/json_annotation.dart';

import 'moon_phases_data.dart';

part 'moon_phases_response.g.dart';

@JsonSerializable()
class MoonPhasesResponse {
  bool? success;
  String? service;
  MoonPhasesData? data;
  DateTime? timestamp;

  MoonPhasesResponse({this.success, this.service, this.data, this.timestamp});

  factory MoonPhasesResponse.fromJson(Map<String, dynamic> json) {
    return _$MoonPhasesResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MoonPhasesResponseToJson(this);
}
