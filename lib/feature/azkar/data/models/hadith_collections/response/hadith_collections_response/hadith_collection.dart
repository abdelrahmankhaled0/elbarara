import 'package:json_annotation/json_annotation.dart';

part 'hadith_collection.g.dart';

@JsonSerializable()
class HadithCollection {
  String? key;
  String? name;
  @JsonKey(name: 'arabic_name')
  String? arabicName;
  String? author;
  String? reliability;
  @JsonKey(name: 'total_hadiths')
  int? totalHadiths;

  HadithCollection({
    this.key,
    this.name,
    this.arabicName,
    this.author,
    this.reliability,
    this.totalHadiths,
  });

  factory HadithCollection.fromJson(Map<String, dynamic> json) {
    return _$HadithCollectionFromJson(json);
  }

  Map<String, dynamic> toJson() => _$HadithCollectionToJson(this);
}
