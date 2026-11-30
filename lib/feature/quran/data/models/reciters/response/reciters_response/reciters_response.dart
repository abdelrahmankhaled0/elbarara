import 'package:json_annotation/json_annotation.dart';

import 'reciters_data.dart';

part 'reciters_response.g.dart';

@JsonSerializable()
class RecitersResponse {
  bool? success;
  String? service;
  RecitersData? data;
  DateTime? timestamp;

  RecitersResponse({this.success, this.service, this.data, this.timestamp});

  factory RecitersResponse.fromJson(Map<String, dynamic> json) {
    return _$RecitersResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RecitersResponseToJson(this);
}
