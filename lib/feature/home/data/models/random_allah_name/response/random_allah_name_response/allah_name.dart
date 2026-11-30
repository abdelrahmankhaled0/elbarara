import 'package:json_annotation/json_annotation.dart';

part 'allah_name.g.dart';

@JsonSerializable()
class AllahName {
  int? number;
  String? arabic;
  String? transliteration;
  String? english;
  String? meaning;

  AllahName({
    this.number,
    this.arabic,
    this.transliteration,
    this.english,
    this.meaning,
  });

  factory AllahName.fromJson(Map<String, dynamic> json) {
    return _$AllahNameFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AllahNameToJson(this);
}
