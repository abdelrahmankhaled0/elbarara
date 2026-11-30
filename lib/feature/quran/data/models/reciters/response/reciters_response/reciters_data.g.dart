// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reciters_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecitersData _$RecitersDataFromJson(Map<String, dynamic> json) => RecitersData(
  total: (json['total'] as num?)?.toInt(),
  reciters: (json['reciters'] as List<dynamic>?)
      ?.map((e) => Reciter.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$RecitersDataToJson(RecitersData instance) =>
    <String, dynamic>{'total': instance.total, 'reciters': instance.reciters};
