// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'word_transliteration.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WordTransliteration _$WordTransliterationFromJson(Map<String, dynamic> json) =>
    WordTransliteration(
      text: json['text'] as String?,
      languageName: json['language_name'] as String?,
    );

Map<String, dynamic> _$WordTransliterationToJson(
  WordTransliteration instance,
) => <String, dynamic>{
  'text': instance.text,
  'language_name': instance.languageName,
};
