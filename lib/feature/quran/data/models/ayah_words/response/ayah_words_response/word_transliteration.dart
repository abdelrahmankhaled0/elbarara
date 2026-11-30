import 'package:json_annotation/json_annotation.dart';

part 'word_transliteration.g.dart';

@JsonSerializable()
class WordTransliteration {
  String? text;
  @JsonKey(name: 'language_name')
  String? languageName;

  WordTransliteration({this.text, this.languageName});

  factory WordTransliteration.fromJson(Map<String, dynamic> json) {
    return _$WordTransliterationFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WordTransliterationToJson(this);
}
