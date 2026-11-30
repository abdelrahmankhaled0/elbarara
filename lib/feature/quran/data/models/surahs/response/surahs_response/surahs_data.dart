import 'package:json_annotation/json_annotation.dart';

import 'surah_info.dart';

part 'surahs_data.g.dart';

@JsonSerializable()
class SurahsData {
  int? total;
  List<SurahInfo>? surahs;

  SurahsData({this.total, this.surahs});

  factory SurahsData.fromJson(Map<String, dynamic> json) {
    return _$SurahsDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SurahsDataToJson(this);
}
