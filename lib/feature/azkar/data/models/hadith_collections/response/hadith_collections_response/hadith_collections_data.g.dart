// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hadith_collections_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HadithCollectionsData _$HadithCollectionsDataFromJson(
  Map<String, dynamic> json,
) => HadithCollectionsData(
  collections: (json['collections'] as List<dynamic>?)
      ?.map((e) => HadithCollection.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$HadithCollectionsDataToJson(
  HadithCollectionsData instance,
) => <String, dynamic>{'collections': instance.collections};
