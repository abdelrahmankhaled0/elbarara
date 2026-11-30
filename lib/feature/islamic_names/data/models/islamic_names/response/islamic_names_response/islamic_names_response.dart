import 'package:json_annotation/json_annotation.dart';

import 'islamic_names_data.dart';

part 'islamic_names_response.g.dart';

@JsonSerializable()
class IslamicNamesResponse {
  bool? success;
  String? service;
  IslamicNamesData? data;
  DateTime? timestamp;

  IslamicNamesResponse({this.success, this.service, this.data, this.timestamp});

  factory IslamicNamesResponse.fromJson(Map<String, dynamic> json) {
    return _$IslamicNamesResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$IslamicNamesResponseToJson(this);
}
