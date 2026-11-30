import 'package:json_annotation/json_annotation.dart';

import 'ayah_words_data.dart';

part 'ayah_words_response.g.dart';

@JsonSerializable()
class AyahWordsResponse {
  bool? success;
  String? service;
  AyahWordsData? data;
  DateTime? timestamp;

  AyahWordsResponse({this.success, this.service, this.data, this.timestamp});

  factory AyahWordsResponse.fromJson(Map<String, dynamic> json) {
    return _$AyahWordsResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AyahWordsResponseToJson(this);
}
