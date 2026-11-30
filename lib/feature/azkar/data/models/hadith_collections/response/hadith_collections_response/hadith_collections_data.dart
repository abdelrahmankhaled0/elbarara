import 'package:json_annotation/json_annotation.dart';

import 'hadith_collection.dart';

part 'hadith_collections_data.g.dart';

@JsonSerializable()
class HadithCollectionsData {
  List<HadithCollection>? collections;

  HadithCollectionsData({this.collections});

  factory HadithCollectionsData.fromJson(Map<String, dynamic> json) {
    return _$HadithCollectionsDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$HadithCollectionsDataToJson(this);
}
