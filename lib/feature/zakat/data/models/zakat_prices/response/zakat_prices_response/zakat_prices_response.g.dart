// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zakat_prices_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ZakatPricesResponse _$ZakatPricesResponseFromJson(Map<String, dynamic> json) =>
    ZakatPricesResponse(
      success: json['success'] as bool?,
      service: json['service'] as String?,
      data: json['data'] == null
          ? null
          : ZakatPricesData.fromJson(json['data'] as Map<String, dynamic>),
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$ZakatPricesResponseToJson(
  ZakatPricesResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'service': instance.service,
  'data': instance.data,
  'timestamp': instance.timestamp?.toIso8601String(),
};
