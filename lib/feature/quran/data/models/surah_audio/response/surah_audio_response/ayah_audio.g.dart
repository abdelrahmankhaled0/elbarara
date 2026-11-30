// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ayah_audio.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AyahAudio _$AyahAudioFromJson(Map<String, dynamic> json) => AyahAudio(
  verseKey: json['verse_key'] as String?,
  ayah: (json['ayah'] as num?)?.toInt(),
  audioUrl: json['audio_url'] as String?,
);

Map<String, dynamic> _$AyahAudioToJson(AyahAudio instance) => <String, dynamic>{
  'verse_key': instance.verseKey,
  'ayah': instance.ayah,
  'audio_url': instance.audioUrl,
};
