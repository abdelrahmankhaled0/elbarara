import 'package:json_annotation/json_annotation.dart';

import 'quran_search_data.dart';

part 'quran_search_response.g.dart';

@JsonSerializable()
class QuranSearchResponse {
  bool? success;
  String? service;
  QuranSearchData? data;
  DateTime? timestamp;

  QuranSearchResponse({this.success, this.service, this.data, this.timestamp});

  factory QuranSearchResponse.fromJson(Map<String, dynamic> json) {
    return _$QuranSearchResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$QuranSearchResponseToJson(this);
}
