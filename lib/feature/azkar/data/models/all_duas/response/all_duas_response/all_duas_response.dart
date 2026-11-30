import 'package:json_annotation/json_annotation.dart';

import 'all_duas_data.dart';

part 'all_duas_response.g.dart';

@JsonSerializable()
class AllDuasResponse {
  bool? success;
  String? service;
  AllDuasData? data;
  DateTime? timestamp;

  AllDuasResponse({this.success, this.service, this.data, this.timestamp});

  factory AllDuasResponse.fromJson(Map<String, dynamic> json) {
    return _$AllDuasResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AllDuasResponseToJson(this);
}
