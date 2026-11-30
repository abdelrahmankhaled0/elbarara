import 'package:json_annotation/json_annotation.dart';

import 'mutashabih_verse.dart';

part 'ayah_mutashabihat_response.g.dart';

@JsonSerializable()
class AyahMutashabihatResponse {
  bool? success;
  String? service;
  MutashabihVerse? data;
  DateTime? timestamp;

  AyahMutashabihatResponse({
    this.success,
    this.service,
    this.data,
    this.timestamp,
  });

  factory AyahMutashabihatResponse.fromJson(Map<String, dynamic> json) {
    return _$AyahMutashabihatResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AyahMutashabihatResponseToJson(this);
}
