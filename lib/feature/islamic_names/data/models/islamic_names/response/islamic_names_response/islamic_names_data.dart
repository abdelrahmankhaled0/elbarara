import 'package:json_annotation/json_annotation.dart';

import 'islamic_name.dart';

part 'islamic_names_data.g.dart';

@JsonSerializable()
class IslamicNamesData {
  int? total;
  List<IslamicName>? names;

  IslamicNamesData({this.total, this.names});

  factory IslamicNamesData.fromJson(Map<String, dynamic> json) {
    return _$IslamicNamesDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$IslamicNamesDataToJson(this);
}
