// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dua_category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DuaCategory _$DuaCategoryFromJson(Map<String, dynamic> json) => DuaCategory(
  id: json['id'] as String?,
  name: json['name'] as String?,
  description: json['description'] as String?,
  count: (json['count'] as num?)?.toInt(),
);

Map<String, dynamic> _$DuaCategoryToJson(DuaCategory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'count': instance.count,
    };
