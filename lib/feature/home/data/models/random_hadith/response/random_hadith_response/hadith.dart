import 'package:json_annotation/json_annotation.dart';

part 'hadith.g.dart';

@JsonSerializable()
class Hadith {
  String? id;
  String? collection;
  @JsonKey(name: 'collection_name')
  String? collectionName;
  int? hadithnumber;
  String? arabic;
  String? english;
  dynamic grade;

  Hadith({
    this.id,
    this.collection,
    this.collectionName,
    this.hadithnumber,
    this.arabic,
    this.english,
    this.grade,
  });

  factory Hadith.fromJson(Map<String, dynamic> json) {
    return _$HadithFromJson(json);
  }

  Map<String, dynamic> toJson() => _$HadithToJson(this);
}
