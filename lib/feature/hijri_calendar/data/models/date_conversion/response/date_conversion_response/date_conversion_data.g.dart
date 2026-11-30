// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'date_conversion_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DateConversionData _$DateConversionDataFromJson(Map<String, dynamic> json) =>
    DateConversionData(
      hijri: json['hijri'] == null
          ? null
          : HijriDateInfo.fromJson(json['hijri'] as Map<String, dynamic>),
      gregorian: json['gregorian'] == null
          ? null
          : GregorianDateInfo.fromJson(
              json['gregorian'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$DateConversionDataToJson(DateConversionData instance) =>
    <String, dynamic>{'hijri': instance.hijri, 'gregorian': instance.gregorian};
