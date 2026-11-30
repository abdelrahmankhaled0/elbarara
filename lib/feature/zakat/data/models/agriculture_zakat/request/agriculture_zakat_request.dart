import 'package:json_annotation/json_annotation.dart';

part 'agriculture_zakat_request.g.dart';

@JsonSerializable(includeIfNull: false)
class AgricultureZakatRequest {
  double? value;
  @JsonKey(name: 'water_source')
  String? waterSource;

  AgricultureZakatRequest({this.value, this.waterSource});

  factory AgricultureZakatRequest.fromJson(Map<String, dynamic> json) {
    return _$AgricultureZakatRequestFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AgricultureZakatRequestToJson(this);
}
