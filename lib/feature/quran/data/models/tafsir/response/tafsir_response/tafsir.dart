import 'package:json_annotation/json_annotation.dart';

part 'tafsir.g.dart';

@JsonSerializable()
class Tafsir {
  String? key;
  String? name;
  String? language;
  String? author;
  String? text;

  Tafsir({this.key, this.name, this.language, this.author, this.text});

  factory Tafsir.fromJson(Map<String, dynamic> json) {
    return _$TafsirFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TafsirToJson(this);
}
