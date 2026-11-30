// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'islamic_events_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IslamicEventsData _$IslamicEventsDataFromJson(Map<String, dynamic> json) =>
    IslamicEventsData(
      currentHijriDate: json['current_hijri_date'] == null
          ? null
          : DateConversionData.fromJson(
              json['current_hijri_date'] as Map<String, dynamic>,
            ),
      events: (json['events'] as List<dynamic>?)
          ?.map((e) => IslamicEvent.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$IslamicEventsDataToJson(IslamicEventsData instance) =>
    <String, dynamic>{
      'current_hijri_date': instance.currentHijriDate,
      'events': instance.events,
    };
