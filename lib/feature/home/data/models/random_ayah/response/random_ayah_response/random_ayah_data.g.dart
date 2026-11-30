// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'random_ayah_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RandomAyahData _$RandomAyahDataFromJson(Map<String, dynamic> json) =>
    RandomAyahData(
      surah: json['surah'] == null
          ? null
          : Surah.fromJson(json['surah'] as Map<String, dynamic>),
      verse: json['verse'] == null
          ? null
          : Verse.fromJson(json['verse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RandomAyahDataToJson(RandomAyahData instance) =>
    <String, dynamic>{'surah': instance.surah, 'verse': instance.verse};
