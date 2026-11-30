import 'package:json_annotation/json_annotation.dart';

import 'package:elbarara/feature/quran/data/models/surah_details/response/surah_details_response/quran_verse.dart';

part 'juz_data.g.dart';

@JsonSerializable()
class JuzData {
  @JsonKey(name: 'juz_number')
  int? juzNumber;
  @JsonKey(name: 'total_verses')
  int? totalVerses;
  List<QuranVerse>? verses;

  JuzData({this.juzNumber, this.totalVerses, this.verses});

  factory JuzData.fromJson(Map<String, dynamic> json) {
    return _$JuzDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$JuzDataToJson(this);
}
