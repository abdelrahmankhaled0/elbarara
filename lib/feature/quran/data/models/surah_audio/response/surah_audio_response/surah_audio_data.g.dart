// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'surah_audio_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SurahAudioData _$SurahAudioDataFromJson(Map<String, dynamic> json) =>
    SurahAudioData(
      fullSurahAudio: json['full_surah_audio'] as String?,
      ayahByAyah: (json['ayah_by_ayah'] as List<dynamic>?)
          ?.map((e) => AyahAudio.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SurahAudioDataToJson(SurahAudioData instance) =>
    <String, dynamic>{
      'full_surah_audio': instance.fullSurahAudio,
      'ayah_by_ayah': instance.ayahByAyah,
    };
