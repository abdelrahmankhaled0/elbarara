import 'package:json_annotation/json_annotation.dart';

import 'tafsir_data.dart';

part 'tafsir_response.g.dart';

@JsonSerializable()
class TafsirResponse {
  bool? success;
  String? service;
  TafsirData? data;
  DateTime? timestamp;

  TafsirResponse({this.success, this.service, this.data, this.timestamp});

  factory TafsirResponse.fromJson(Map<String, dynamic> json) {
    return _$TafsirResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TafsirResponseToJson(this);
}
