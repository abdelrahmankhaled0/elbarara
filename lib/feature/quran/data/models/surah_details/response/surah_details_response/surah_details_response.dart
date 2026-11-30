import 'package:json_annotation/json_annotation.dart';

import 'surah_details_data.dart';

part 'surah_details_response.g.dart';

@JsonSerializable()
class SurahDetailsResponse {
  bool? success;
  String? service;
  SurahDetailsData? data;
  DateTime? timestamp;

  SurahDetailsResponse({this.success, this.service, this.data, this.timestamp});

  factory SurahDetailsResponse.fromJson(Map<String, dynamic> json) {
    return _$SurahDetailsResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SurahDetailsResponseToJson(this);
}
