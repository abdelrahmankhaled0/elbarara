import 'package:json_annotation/json_annotation.dart';

import 'reciter.dart';

part 'reciters_data.g.dart';

@JsonSerializable()
class RecitersData {
  int? total;
  List<Reciter>? reciters;

  RecitersData({this.total, this.reciters});

  factory RecitersData.fromJson(Map<String, dynamic> json) {
    return _$RecitersDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RecitersDataToJson(this);
}
