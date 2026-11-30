// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reciter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Reciter _$ReciterFromJson(Map<String, dynamic> json) => Reciter(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  nameArabic: json['name_arabic'] as String?,
  style: json['style'] as String?,
);

Map<String, dynamic> _$ReciterToJson(Reciter instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'name_arabic': instance.nameArabic,
  'style': instance.style,
};
