import 'package:json_annotation/json_annotation.dart';

import 'word_transliteration.dart';

part 'word.g.dart';

@JsonSerializable()
class Word {
  int? position;
  String? arabic;
  WordTransliteration? transliteration;
  String? translation;
  String? type;

  Word({
    this.position,
    this.arabic,
    this.transliteration,
    this.translation,
    this.type,
  });

  factory Word.fromJson(Map<String, dynamic> json) {
    return _$WordFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WordToJson(this);
}
