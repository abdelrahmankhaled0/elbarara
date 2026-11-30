import 'package:json_annotation/json_annotation.dart';

part 'islamic_name.g.dart';

@JsonSerializable()
class IslamicName {
  int? id;
  String? name;
  String? arabic;
  String? gender;
  String? meaning;
  String? origin;
  String? root;
  String? note;

  IslamicName({
    this.id,
    this.name,
    this.arabic,
    this.gender,
    this.meaning,
    this.origin,
    this.root,
    this.note,
  });

  factory IslamicName.fromJson(Map<String, dynamic> json) {
    return _$IslamicNameFromJson(json);
  }

  Map<String, dynamic> toJson() => _$IslamicNameToJson(this);
}
