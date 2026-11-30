import 'package:json_annotation/json_annotation.dart';

import 'zakat_calculate_data.dart';

part 'zakat_calculate_response.g.dart';

@JsonSerializable()
class ZakatCalculateResponse {
  bool? success;
  String? service;
  ZakatCalculateData? data;
  DateTime? timestamp;

  ZakatCalculateResponse({
    this.success,
    this.service,
    this.data,
    this.timestamp,
  });

  factory ZakatCalculateResponse.fromJson(Map<String, dynamic> json) {
    return _$ZakatCalculateResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ZakatCalculateResponseToJson(this);
}
