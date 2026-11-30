import 'package:json_annotation/json_annotation.dart';

part 'surah_info.g.dart';

@JsonSerializable()
class SurahInfo {
  int? number;
  @JsonKey(name: 'name_arabic')
  String? nameArabic;
  @JsonKey(name: 'name_english')
  String? nameEnglish;
  @JsonKey(name: 'revelation_place')
  String? revelationPlace;
  @JsonKey(name: 'revelation_order')
  int? revelationOrder;
  @JsonKey(name: 'verses_count')
  int? versesCount;
  @JsonKey(name: 'bismillah_pre')
  bool? bismillahPre;

  SurahInfo({
    this.number,
    this.nameArabic,
    this.nameEnglish,
    this.revelationPlace,
    this.revelationOrder,
    this.versesCount,
    this.bismillahPre,
  });

  factory SurahInfo.fromJson(Map<String, dynamic> json) {
    return _$SurahInfoFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SurahInfoToJson(this);
}
