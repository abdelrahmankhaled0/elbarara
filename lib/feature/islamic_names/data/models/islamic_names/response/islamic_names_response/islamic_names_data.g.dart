// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'islamic_names_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IslamicNamesData _$IslamicNamesDataFromJson(Map<String, dynamic> json) =>
    IslamicNamesData(
      total: (json['total'] as num?)?.toInt(),
      names: (json['names'] as List<dynamic>?)
          ?.map((e) => IslamicName.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$IslamicNamesDataToJson(IslamicNamesData instance) =>
    <String, dynamic>{'total': instance.total, 'names': instance.names};
