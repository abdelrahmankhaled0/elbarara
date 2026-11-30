import 'package:json_annotation/json_annotation.dart';

import 'allah_name.dart';

part 'allah_name_data.g.dart';

@JsonSerializable()
class AllahNameData {
  AllahName? name;

  AllahNameData({this.name});

  factory AllahNameData.fromJson(Map<String, dynamic> json) {
    return _$AllahNameDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AllahNameDataToJson(this);
}
