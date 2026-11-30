import 'package:json_annotation/json_annotation.dart';

part 'surah.g.dart';

@JsonSerializable()
class Surah {
  int? number;
  @JsonKey(name: 'name_arabic')
  String? nameArabic;
  @JsonKey(name: 'name_english')
  String? nameEnglish;
  @JsonKey(name: 'name_translation')
  String? nameTranslation;

  Surah({this.number, this.nameArabic, this.nameEnglish, this.nameTranslation});

  factory Surah.fromJson(Map<String, dynamic> json) {
    return _$SurahFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SurahToJson(this);
}
