// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'islamic_name.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IslamicName _$IslamicNameFromJson(Map<String, dynamic> json) => IslamicName(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  arabic: json['arabic'] as String?,
  gender: json['gender'] as String?,
  meaning: json['meaning'] as String?,
  origin: json['origin'] as String?,
  root: json['root'] as String?,
  note: json['note'] as String?,
);

Map<String, dynamic> _$IslamicNameToJson(IslamicName instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'arabic': instance.arabic,
      'gender': instance.gender,
      'meaning': instance.meaning,
      'origin': instance.origin,
      'root': instance.root,
      'note': instance.note,
    };
