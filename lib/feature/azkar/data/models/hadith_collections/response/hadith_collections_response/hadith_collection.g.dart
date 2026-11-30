// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hadith_collection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HadithCollection _$HadithCollectionFromJson(Map<String, dynamic> json) =>
    HadithCollection(
      key: json['key'] as String?,
      name: json['name'] as String?,
      arabicName: json['arabic_name'] as String?,
      author: json['author'] as String?,
      reliability: json['reliability'] as String?,
      totalHadiths: (json['total_hadiths'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HadithCollectionToJson(HadithCollection instance) =>
    <String, dynamic>{
      'key': instance.key,
      'name': instance.name,
      'arabic_name': instance.arabicName,
      'author': instance.author,
      'reliability': instance.reliability,
      'total_hadiths': instance.totalHadiths,
    };
