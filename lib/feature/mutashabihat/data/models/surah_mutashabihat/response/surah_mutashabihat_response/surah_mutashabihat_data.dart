import 'package:json_annotation/json_annotation.dart';

import 'package:elbarara/feature/mutashabihat/data/models/ayah_mutashabihat/response/ayah_mutashabihat_response/mutashabih_verse.dart';

part 'surah_mutashabihat_data.g.dart';

@JsonSerializable()
class SurahMutashabihatData {
  int? surah;
  @JsonKey(name: 'surah_name_arabic')
  String? surahNameArabic;
  int? total;
  int? page;
  int? limit;
  @JsonKey(name: 'total_pages')
  int? totalPages;
  List<MutashabihVerse>? verses;

  SurahMutashabihatData({
    this.surah,
    this.surahNameArabic,
    this.total,
    this.page,
    this.limit,
    this.totalPages,
    this.verses,
  });

  factory SurahMutashabihatData.fromJson(Map<String, dynamic> json) {
    return _$SurahMutashabihatDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SurahMutashabihatDataToJson(this);
}
