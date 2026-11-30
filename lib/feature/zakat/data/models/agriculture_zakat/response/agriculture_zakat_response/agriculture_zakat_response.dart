import 'package:json_annotation/json_annotation.dart';

import 'agriculture_zakat_data.dart';

part 'agriculture_zakat_response.g.dart';

@JsonSerializable()
class AgricultureZakatResponse {
  bool? success;
  String? service;
  AgricultureZakatData? data;
  DateTime? timestamp;

  AgricultureZakatResponse({
    this.success,
    this.service,
    this.data,
    this.timestamp,
  });

  factory AgricultureZakatResponse.fromJson(Map<String, dynamic> json) {
    return _$AgricultureZakatResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AgricultureZakatResponseToJson(this);
}
