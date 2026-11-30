import 'package:json_annotation/json_annotation.dart';

part 'reciter.g.dart';

@JsonSerializable()
class Reciter {
  int? id;
  String? name;
  @JsonKey(name: 'name_arabic')
  String? nameArabic;
  String? style;

  Reciter({this.id, this.name, this.nameArabic, this.style});

  factory Reciter.fromJson(Map<String, dynamic> json) {
    return _$ReciterFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ReciterToJson(this);
}
