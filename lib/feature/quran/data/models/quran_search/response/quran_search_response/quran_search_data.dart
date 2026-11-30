import 'package:json_annotation/json_annotation.dart';

import 'search_result.dart';

part 'quran_search_data.g.dart';

@JsonSerializable()
class QuranSearchData {
  String? query;
  @JsonKey(name: 'results_count')
  int? resultsCount;
  List<SearchResult>? results;

  QuranSearchData({this.query, this.resultsCount, this.results});

  factory QuranSearchData.fromJson(Map<String, dynamic> json) {
    return _$QuranSearchDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$QuranSearchDataToJson(this);
}
