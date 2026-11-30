import 'package:json_annotation/json_annotation.dart';

part 'ayah_audio.g.dart';

@JsonSerializable()
class AyahAudio {
  @JsonKey(name: 'verse_key')
  String? verseKey;
  int? ayah;
  @JsonKey(name: 'audio_url')
  String? audioUrl;

  AyahAudio({this.verseKey, this.ayah, this.audioUrl});

  factory AyahAudio.fromJson(Map<String, dynamic> json) {
    return _$AyahAudioFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AyahAudioToJson(this);
}
