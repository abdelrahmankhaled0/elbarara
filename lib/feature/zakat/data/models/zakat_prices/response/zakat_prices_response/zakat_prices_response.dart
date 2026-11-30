import 'package:json_annotation/json_annotation.dart';

import 'zakat_prices_data.dart';

part 'zakat_prices_response.g.dart';

@JsonSerializable()
class ZakatPricesResponse {
  bool? success;
  String? service;
  ZakatPricesData? data;
  DateTime? timestamp;

  ZakatPricesResponse({this.success, this.service, this.data, this.timestamp});

  factory ZakatPricesResponse.fromJson(Map<String, dynamic> json) {
    return _$ZakatPricesResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ZakatPricesResponseToJson(this);
}
