import 'package:json_annotation/json_annotation.dart';

import 'package:elbarara/feature/quran/data/models/surahs/response/surahs_response/surah_info.dart';

import 'quran_verse.dart';

part 'surah_details_data.g.dart';

@JsonSerializable()
class SurahDetailsData {
  SurahInfo? surah;
  @JsonKey(name: 'total_verses')
  int? totalVerses;
  List<QuranVerse>? verses;

  SurahDetailsData({this.surah, this.totalVerses, this.verses});

  factory SurahDetailsData.fromJson(Map<String, dynamic> json) {
    return _$SurahDetailsDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SurahDetailsDataToJson(this);
}
