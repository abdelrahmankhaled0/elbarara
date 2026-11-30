// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quran_search_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuranSearchData _$QuranSearchDataFromJson(Map<String, dynamic> json) =>
    QuranSearchData(
      query: json['query'] as String?,
      resultsCount: (json['results_count'] as num?)?.toInt(),
      results: (json['results'] as List<dynamic>?)
          ?.map((e) => SearchResult.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$QuranSearchDataToJson(QuranSearchData instance) =>
    <String, dynamic>{
      'query': instance.query,
      'results_count': instance.resultsCount,
      'results': instance.results,
    };
