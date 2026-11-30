import 'package:json_annotation/json_annotation.dart';

import 'similar_verse.dart';

part 'mutashabih_verse.g.dart';

@JsonSerializable()
class MutashabihVerse {
  @JsonKey(name: 'verse_key')
  String? verseKey;
  int? surah;
  int? ayah;
  @JsonKey(name: 'surah_name_arabic')
  String? surahNameArabic;
  @JsonKey(name: 'surah_name_english')
  String? surahNameEnglish;
  String? arabic;
  String? translation;
  @JsonKey(name: 'similar_verses')
  List<SimilarVerse>? similarVerses;

  MutashabihVerse({
    this.verseKey,
    this.surah,
    this.ayah,
    this.surahNameArabic,
    this.surahNameEnglish,
    this.arabic,
    this.translation,
    this.similarVerses,
  });

  factory MutashabihVerse.fromJson(Map<String, dynamic> json) {
    return _$MutashabihVerseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MutashabihVerseToJson(this);
}
