// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_duas_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllDuasData _$AllDuasDataFromJson(Map<String, dynamic> json) => AllDuasData(
  total: (json['total'] as num?)?.toInt(),
  categories: (json['categories'] as List<dynamic>?)
      ?.map((e) => DuaCategory.fromJson(e as Map<String, dynamic>))
      .toList(),
  duas: (json['duas'] as List<dynamic>?)
      ?.map((e) => Dua.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$AllDuasDataToJson(AllDuasData instance) =>
    <String, dynamic>{
      'total': instance.total,
      'categories': instance.categories,
      'duas': instance.duas,
    };
