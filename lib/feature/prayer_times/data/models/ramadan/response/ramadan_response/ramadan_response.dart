import 'package:json_annotation/json_annotation.dart';

import 'ramadan_data.dart';

part 'ramadan_response.g.dart';

@JsonSerializable()
class RamadanResponse {
  bool? success;
  String? service;
  RamadanData? data;
  DateTime? timestamp;

  RamadanResponse({this.success, this.service, this.data, this.timestamp});

  factory RamadanResponse.fromJson(Map<String, dynamic> json) {
    return _$RamadanResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RamadanResponseToJson(this);
}
