import 'package:json_annotation/json_annotation.dart';

part 'dua_category.g.dart';

@JsonSerializable()
class DuaCategory {
  String? id;
  String? name;
  String? description;
  int? count;

  DuaCategory({this.id, this.name, this.description, this.count});

  factory DuaCategory.fromJson(Map<String, dynamic> json) {
    return _$DuaCategoryFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DuaCategoryToJson(this);
}
