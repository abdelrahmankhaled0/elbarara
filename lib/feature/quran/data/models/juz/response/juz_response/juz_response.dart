import 'package:json_annotation/json_annotation.dart';

import 'juz_data.dart';

part 'juz_response.g.dart';

@JsonSerializable()
class JuzResponse {
  bool? success;
  String? service;
  JuzData? data;
  DateTime? timestamp;

  JuzResponse({this.success, this.service, this.data, this.timestamp});

  factory JuzResponse.fromJson(Map<String, dynamic> json) {
    return _$JuzResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$JuzResponseToJson(this);
}
