import 'package:json_annotation/json_annotation.dart';

import 'allah_name_data.dart';

part 'random_allah_name_response.g.dart';

@JsonSerializable()
class RandomAllahNameResponse {
  bool? success;
  String? service;
  AllahNameData? data;
  DateTime? timestamp;

  RandomAllahNameResponse({
    this.success,
    this.service,
    this.data,
    this.timestamp,
  });

  factory RandomAllahNameResponse.fromJson(Map<String, dynamic> json) {
    return _$RandomAllahNameResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RandomAllahNameResponseToJson(this);
}
