import 'package:json_annotation/json_annotation.dart';

import 'package:elbarara/feature/home/data/models/random_allah_name/response/random_allah_name_response/allah_name.dart';

part 'asma_ul_husna_data.g.dart';

@JsonSerializable()
class AsmaUlHusnaData {
  @JsonKey(name: 'total_count')
  int? totalCount;
  List<AllahName>? names;

  AsmaUlHusnaData({this.totalCount, this.names});

  factory AsmaUlHusnaData.fromJson(Map<String, dynamic> json) {
    return _$AsmaUlHusnaDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AsmaUlHusnaDataToJson(this);
}
