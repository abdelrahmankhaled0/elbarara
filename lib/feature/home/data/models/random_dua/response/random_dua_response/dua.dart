import 'package:json_annotation/json_annotation.dart';

part 'dua.g.dart';

@JsonSerializable()
class Dua {
  int? id;
  String? category;
  String? title;
  String? arabic;
  String? transliteration;
  String? translation;
  String? source;
  int? repeat;
  String? reference;

  Dua({
    this.id,
    this.category,
    this.title,
    this.arabic,
    this.transliteration,
    this.translation,
    this.source,
    this.repeat,
    this.reference,
  });

  factory Dua.fromJson(Map<String, dynamic> json) {
    return _$DuaFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DuaToJson(this);
}
