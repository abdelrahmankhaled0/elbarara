import 'package:json_annotation/json_annotation.dart';

import 'hadith.dart';

part 'random_hadith_response.g.dart';

@JsonSerializable()
class RandomHadithResponse {
  bool? success;
  String? service;
  Hadith? data;
  DateTime? timestamp;

  RandomHadithResponse({this.success, this.service, this.data, this.timestamp});

  factory RandomHadithResponse.fromJson(Map<String, dynamic> json) {
    return _$RandomHadithResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RandomHadithResponseToJson(this);
}
