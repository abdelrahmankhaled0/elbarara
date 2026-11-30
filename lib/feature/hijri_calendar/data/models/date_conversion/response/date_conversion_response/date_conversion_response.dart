import 'package:json_annotation/json_annotation.dart';

import 'date_conversion_data.dart';

part 'date_conversion_response.g.dart';

@JsonSerializable()
class DateConversionResponse {
  bool? success;
  String? service;
  DateConversionData? data;
  DateTime? timestamp;

  DateConversionResponse({
    this.success,
    this.service,
    this.data,
    this.timestamp,
  });

  factory DateConversionResponse.fromJson(Map<String, dynamic> json) {
    return _$DateConversionResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DateConversionResponseToJson(this);
}
