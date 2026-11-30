import 'package:json_annotation/json_annotation.dart';

import 'package:elbarara/feature/home/data/models/random_hadith/response/random_hadith_response/hadith.dart';

part 'hadith_page_data.g.dart';

@JsonSerializable()
class HadithPageData {
  String? collection;
  int? page;
  @JsonKey(name: 'total_pages')
  int? totalPages;
  List<Hadith>? hadiths;

  HadithPageData({this.collection, this.page, this.totalPages, this.hadiths});

  factory HadithPageData.fromJson(Map<String, dynamic> json) {
    return _$HadithPageDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$HadithPageDataToJson(this);
}
