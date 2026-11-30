import 'package:json_annotation/json_annotation.dart';

part 'search_result.g.dart';

@JsonSerializable()
class SearchResult {
  @JsonKey(name: 'verse_key')
  String? verseKey;
  @JsonKey(name: 'surah_number')
  int? surahNumber;
  @JsonKey(name: 'surah_name')
  String? surahName;
  int? ayah;
  String? arabic;
  String? translation;

  SearchResult({
    this.verseKey,
    this.surahNumber,
    this.surahName,
    this.ayah,
    this.arabic,
    this.translation,
  });

  factory SearchResult.fromJson(Map<String, dynamic> json) {
    return _$SearchResultFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SearchResultToJson(this);
}
