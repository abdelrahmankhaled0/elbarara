import 'package:json_annotation/json_annotation.dart';

import 'surah_audio_data.dart';

part 'surah_audio_response.g.dart';

@JsonSerializable()
class SurahAudioResponse {
  bool? success;
  String? service;
  SurahAudioData? data;
  DateTime? timestamp;

  SurahAudioResponse({this.success, this.service, this.data, this.timestamp});

  factory SurahAudioResponse.fromJson(Map<String, dynamic> json) {
    return _$SurahAudioResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SurahAudioResponseToJson(this);
}
