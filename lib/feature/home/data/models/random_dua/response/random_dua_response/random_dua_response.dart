import 'package:json_annotation/json_annotation.dart';

import 'dua.dart';

part 'random_dua_response.g.dart';

@JsonSerializable()
class RandomDuaResponse {
  bool? success;
  String? service;
  Dua? data;
  DateTime? timestamp;

  RandomDuaResponse({this.success, this.service, this.data, this.timestamp});

  factory RandomDuaResponse.fromJson(Map<String, dynamic> json) {
    return _$RandomDuaResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RandomDuaResponseToJson(this);
}
