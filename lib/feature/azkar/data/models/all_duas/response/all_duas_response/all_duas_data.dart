import 'package:json_annotation/json_annotation.dart';

import 'package:elbarara/feature/home/data/models/random_dua/response/random_dua_response/dua.dart';

import 'dua_category.dart';

part 'all_duas_data.g.dart';

@JsonSerializable()
class AllDuasData {
  int? total;
  List<DuaCategory>? categories;
  List<Dua>? duas;

  AllDuasData({this.total, this.categories, this.duas});

  factory AllDuasData.fromJson(Map<String, dynamic> json) {
    return _$AllDuasDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AllDuasDataToJson(this);
}
