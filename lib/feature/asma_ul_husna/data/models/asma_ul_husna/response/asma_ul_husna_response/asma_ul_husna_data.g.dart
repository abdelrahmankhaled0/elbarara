// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asma_ul_husna_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AsmaUlHusnaData _$AsmaUlHusnaDataFromJson(Map<String, dynamic> json) =>
    AsmaUlHusnaData(
      totalCount: (json['total_count'] as num?)?.toInt(),
      names: (json['names'] as List<dynamic>?)
          ?.map((e) => AllahName.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AsmaUlHusnaDataToJson(AsmaUlHusnaData instance) =>
    <String, dynamic>{
      'total_count': instance.totalCount,
      'names': instance.names,
    };
