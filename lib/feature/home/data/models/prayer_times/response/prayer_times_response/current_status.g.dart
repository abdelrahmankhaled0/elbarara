// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentStatus _$CurrentStatusFromJson(Map<String, dynamic> json) =>
    CurrentStatus(
      currentPrayer: json['current_prayer'] as String?,
      nextPrayer: json['next_prayer'] as String?,
      timeUntilNext: json['time_until_next'] as String?,
      minutesUntilNext: (json['minutes_until_next'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CurrentStatusToJson(CurrentStatus instance) =>
    <String, dynamic>{
      'current_prayer': instance.currentPrayer,
      'next_prayer': instance.nextPrayer,
      'time_until_next': instance.timeUntilNext,
      'minutes_until_next': instance.minutesUntilNext,
    };
