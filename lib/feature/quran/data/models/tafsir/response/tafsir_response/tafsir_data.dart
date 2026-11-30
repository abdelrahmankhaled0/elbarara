import 'package:json_annotation/json_annotation.dart';

import 'tafsir.dart';

part 'tafsir_data.g.dart';

@JsonSerializable()
class TafsirData {
  @JsonKey(name: 'verse_key')
  String? verseKey;
  Tafsir? tafsir;

  TafsirData({this.verseKey, this.tafsir});

  factory TafsirData.fromJson(Map<String, dynamic> json) {
    return _$TafsirDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TafsirDataToJson(this);
}
