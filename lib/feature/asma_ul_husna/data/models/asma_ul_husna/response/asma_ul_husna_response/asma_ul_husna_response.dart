import 'package:json_annotation/json_annotation.dart';

import 'asma_ul_husna_data.dart';

part 'asma_ul_husna_response.g.dart';

@JsonSerializable()
class AsmaUlHusnaResponse {
  bool? success;
  String? service;
  AsmaUlHusnaData? data;
  DateTime? timestamp;

  AsmaUlHusnaResponse({this.success, this.service, this.data, this.timestamp});

  factory AsmaUlHusnaResponse.fromJson(Map<String, dynamic> json) {
    return _$AsmaUlHusnaResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AsmaUlHusnaResponseToJson(this);
}
