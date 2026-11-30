import 'package:json_annotation/json_annotation.dart';

part 'api_info.g.dart';

@JsonSerializable()
class ApiInfo {
  @JsonKey(name: 'sadaqah_jariah')
  String? sadaqahJariah;

  ApiInfo({this.sadaqahJariah});

  factory ApiInfo.fromJson(Map<String, dynamic> json) {
    return _$ApiInfoFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ApiInfoToJson(this);
}
