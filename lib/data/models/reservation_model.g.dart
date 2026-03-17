// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reservation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReservationModelImpl _$$ReservationModelImplFromJson(
  Map<String, dynamic> json,
) => _$ReservationModelImpl(
  id: json['id'] as String,
  driverId: json['driver_id'] as String,
  plate: json['plate'] as String,
);

Map<String, dynamic> _$$ReservationModelImplToJson(
  _$ReservationModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'driver_id': instance.driverId,
  'plate': instance.plate,
};
