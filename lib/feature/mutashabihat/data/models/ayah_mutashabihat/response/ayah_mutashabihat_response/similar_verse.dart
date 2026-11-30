import 'package:json_annotation/json_annotation.dart';

part 'similar_verse.g.dart';

@JsonSerializable()
class SimilarVerse {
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

  SimilarVerse({
    this.verseKey,
    this.surah,
    this.ayah,
    this.surahNameArabic,
    this.surahNameEnglish,
    this.arabic,
    this.translation,
  });

  factory SimilarVerse.fromJson(Map<String, dynamic> json) {
    return _$SimilarVerseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SimilarVerseToJson(this);
}
