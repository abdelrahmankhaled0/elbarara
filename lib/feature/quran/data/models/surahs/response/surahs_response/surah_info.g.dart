// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'surah_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SurahInfo _$SurahInfoFromJson(Map<String, dynamic> json) => SurahInfo(
  number: (json['number'] as num?)?.toInt(),
  nameArabic: json['name_arabic'] as String?,
  nameEnglish: json['name_english'] as String?,
  revelationPlace: json['revelation_place'] as String?,
  revelationOrder: (json['revelation_order'] as num?)?.toInt(),
  versesCount: (json['verses_count'] as num?)?.toInt(),
  bismillahPre: json['bismillah_pre'] as bool?,
);

Map<String, dynamic> _$SurahInfoToJson(SurahInfo instance) => <String, dynamic>{
  'number': instance.number,
  'name_arabic': instance.nameArabic,
  'name_english': instance.nameEnglish,
  'revelation_place': instance.revelationPlace,
  'revelation_order': instance.revelationOrder,
  'verses_count': instance.versesCount,
  'bismillah_pre': instance.bismillahPre,
};
