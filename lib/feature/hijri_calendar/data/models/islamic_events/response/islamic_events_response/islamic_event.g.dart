// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'islamic_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IslamicEvent _$IslamicEventFromJson(Map<String, dynamic> json) => IslamicEvent(
  month: (json['month'] as num?)?.toInt(),
  day: (json['day'] as num?)?.toInt(),
  name: json['name'] as String?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$IslamicEventToJson(IslamicEvent instance) =>
    <String, dynamic>{
      'month': instance.month,
      'day': instance.day,
      'name': instance.name,
      'description': instance.description,
    };
