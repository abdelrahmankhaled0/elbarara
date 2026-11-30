// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'word.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Word _$WordFromJson(Map<String, dynamic> json) => Word(
  position: (json['position'] as num?)?.toInt(),
  arabic: json['arabic'] as String?,
  transliteration: json['transliteration'] == null
      ? null
      : WordTransliteration.fromJson(
          json['transliteration'] as Map<String, dynamic>,
        ),
  translation: json['translation'] as String?,
  type: json['type'] as String?,
);

Map<String, dynamic> _$WordToJson(Word instance) => <String, dynamic>{
  'position': instance.position,
  'arabic': instance.arabic,
  'transliteration': instance.transliteration,
  'translation': instance.translation,
  'type': instance.type,
};
