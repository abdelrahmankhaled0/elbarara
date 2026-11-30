// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'surah_mutashabihat_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SurahMutashabihatData _$SurahMutashabihatDataFromJson(
  Map<String, dynamic> json,
) => SurahMutashabihatData(
  surah: (json['surah'] as num?)?.toInt(),
  surahNameArabic: json['surah_name_arabic'] as String?,
  total: (json['total'] as num?)?.toInt(),
  page: (json['page'] as num?)?.toInt(),
  limit: (json['limit'] as num?)?.toInt(),
  totalPages: (json['total_pages'] as num?)?.toInt(),
  verses: (json['verses'] as List<dynamic>?)
      ?.map((e) => MutashabihVerse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SurahMutashabihatDataToJson(
  SurahMutashabihatData instance,
) => <String, dynamic>{
  'surah': instance.surah,
  'surah_name_arabic': instance.surahNameArabic,
  'total': instance.total,
  'page': instance.page,
  'limit': instance.limit,
  'total_pages': instance.totalPages,
  'verses': instance.verses,
};
