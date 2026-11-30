import 'package:json_annotation/json_annotation.dart';

import 'hadith_page_data.dart';

part 'hadith_page_response.g.dart';

@JsonSerializable()
class HadithPageResponse {
  bool? success;
  String? service;
  HadithPageData? data;
  DateTime? timestamp;

  HadithPageResponse({this.success, this.service, this.data, this.timestamp});

  factory HadithPageResponse.fromJson(Map<String, dynamic> json) {
    return _$HadithPageResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$HadithPageResponseToJson(this);
}
