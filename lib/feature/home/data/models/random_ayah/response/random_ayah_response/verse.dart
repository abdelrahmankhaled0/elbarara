import 'package:json_annotation/json_annotation.dart';

part 'verse.g.dart';

@JsonSerializable()
class Verse {
  @JsonKey(name: 'verse_key')
  String? verseKey;
  int? ayah;
  String? arabic;
  String? transliteration;

  Verse({this.verseKey, this.ayah, this.arabic, this.transliteration});

  factory Verse.fromJson(Map<String, dynamic> json) {
    return _$VerseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$VerseToJson(this);
}
