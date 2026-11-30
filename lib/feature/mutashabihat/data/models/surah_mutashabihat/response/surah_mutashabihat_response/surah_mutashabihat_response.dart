import 'package:json_annotation/json_annotation.dart';

import 'surah_mutashabihat_data.dart';

part 'surah_mutashabihat_response.g.dart';

@JsonSerializable()
class SurahMutashabihatResponse {
  bool? success;
  String? service;
  SurahMutashabihatData? data;
  DateTime? timestamp;

  SurahMutashabihatResponse({
    this.success,
    this.service,
    this.data,
    this.timestamp,
  });

  factory SurahMutashabihatResponse.fromJson(Map<String, dynamic> json) {
    return _$SurahMutashabihatResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SurahMutashabihatResponseToJson(this);
}
