import 'package:json_annotation/json_annotation.dart';

import 'surah.dart';
import 'verse.dart';

part 'random_ayah_data.g.dart';

@JsonSerializable()
class RandomAyahData {
  Surah? surah;
  Verse? verse;

  RandomAyahData({this.surah, this.verse});

  factory RandomAyahData.fromJson(Map<String, dynamic> json) {
    return _$RandomAyahDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RandomAyahDataToJson(this);
}
