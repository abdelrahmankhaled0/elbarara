import 'package:json_annotation/json_annotation.dart';

import 'random_ayah_data.dart';

part 'random_ayah_response.g.dart';

@JsonSerializable()
class RandomAyahResponse {
  bool? success;
  String? service;
  RandomAyahData? data;
  DateTime? timestamp;

  RandomAyahResponse({this.success, this.service, this.data, this.timestamp});

  factory RandomAyahResponse.fromJson(Map<String, dynamic> json) {
    return _$RandomAyahResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RandomAyahResponseToJson(this);
}
