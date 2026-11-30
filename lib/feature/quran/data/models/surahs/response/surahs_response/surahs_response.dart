import 'package:json_annotation/json_annotation.dart';

import 'surahs_data.dart';

part 'surahs_response.g.dart';

@JsonSerializable()
class SurahsResponse {
  bool? success;
  String? service;
  SurahsData? data;
  DateTime? timestamp;

  SurahsResponse({this.success, this.service, this.data, this.timestamp});

  factory SurahsResponse.fromJson(Map<String, dynamic> json) {
    return _$SurahsResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SurahsResponseToJson(this);
}
