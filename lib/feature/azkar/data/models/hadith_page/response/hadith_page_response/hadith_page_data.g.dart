// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hadith_page_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HadithPageData _$HadithPageDataFromJson(Map<String, dynamic> json) =>
    HadithPageData(
      collection: json['collection'] as String?,
      page: (json['page'] as num?)?.toInt(),
      totalPages: (json['total_pages'] as num?)?.toInt(),
      hadiths: (json['hadiths'] as List<dynamic>?)
          ?.map((e) => Hadith.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$HadithPageDataToJson(HadithPageData instance) =>
    <String, dynamic>{
      'collection': instance.collection,
      'page': instance.page,
      'total_pages': instance.totalPages,
      'hadiths': instance.hadiths,
    };
