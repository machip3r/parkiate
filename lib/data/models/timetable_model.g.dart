// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timetable_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TimetableModelImpl _$$TimetableModelImplFromJson(Map<String, dynamic> json) =>
    _$TimetableModelImpl(
      id: json['id'] as String,
      parkingSpotId: json['parking_spot_id'] as String,
      weekDay: json['week_day'] as String,
      openTime: json['open_time'] as String,
      closeTime: json['close_time'] as String,
    );

Map<String, dynamic> _$$TimetableModelImplToJson(
  _$TimetableModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'parking_spot_id': instance.parkingSpotId,
  'week_day': instance.weekDay,
  'open_time': instance.openTime,
  'close_time': instance.closeTime,
};
