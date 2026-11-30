import 'package:json_annotation/json_annotation.dart';

import 'hadith_collections_data.dart';

part 'hadith_collections_response.g.dart';

@JsonSerializable()
class HadithCollectionsResponse {
  bool? success;
  String? service;
  HadithCollectionsData? data;
  DateTime? timestamp;

  HadithCollectionsResponse({
    this.success,
    this.service,
    this.data,
    this.timestamp,
  });

  factory HadithCollectionsResponse.fromJson(Map<String, dynamic> json) {
    return _$HadithCollectionsResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$HadithCollectionsResponseToJson(this);
}
