import 'package:json_annotation/json_annotation.dart';

part 'quran_verse.g.dart';

@JsonSerializable()
class QuranVerse {
  @JsonKey(name: 'verse_key')
  String? verseKey;
  int? ayah;
  String? arabic;
  String? translation;

  QuranVerse({this.verseKey, this.ayah, this.arabic, this.translation});

  factory QuranVerse.fromJson(Map<String, dynamic> json) {
    return _$QuranVerseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$QuranVerseToJson(this);
}
