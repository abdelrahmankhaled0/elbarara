import 'package:json_annotation/json_annotation.dart';

import 'api_info.dart';
import 'data.dart';

part 'hijri_date_response.g.dart';

@JsonSerializable()
class HijriDateResponse {
  bool? success;
  String? service;
  Data? data;
  DateTime? timestamp;
  @JsonKey(name: 'api_info')
  ApiInfo? apiInfo;

  HijriDateResponse({
    this.success,
    this.service,
    this.data,
    this.timestamp,
    this.apiInfo,
  });

  factory HijriDateResponse.fromJson(Map<String, dynamic> json) {
    return _$HijriDateResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$HijriDateResponseToJson(this);
}
