// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_moon.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewMoon _$NewMoonFromJson(Map<String, dynamic> json) => NewMoon(
  expectedCrescent: json['expected_crescent'] == null
      ? null
      : ExpectedCrescent.fromJson(
          json['expected_crescent'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$NewMoonToJson(NewMoon instance) => <String, dynamic>{
  'expected_crescent': instance.expectedCrescent,
};
