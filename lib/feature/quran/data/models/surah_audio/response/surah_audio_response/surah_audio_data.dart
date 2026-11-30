import 'package:json_annotation/json_annotation.dart';

import 'ayah_audio.dart';

part 'surah_audio_data.g.dart';

@JsonSerializable()
class SurahAudioData {
  @JsonKey(name: 'full_surah_audio')
  String? fullSurahAudio;
  @JsonKey(name: 'ayah_by_ayah')
  List<AyahAudio>? ayahByAyah;

  SurahAudioData({this.fullSurahAudio, this.ayahByAyah});

  factory SurahAudioData.fromJson(Map<String, dynamic> json) {
    return _$SurahAudioDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SurahAudioDataToJson(this);
}
