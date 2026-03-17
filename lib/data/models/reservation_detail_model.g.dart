// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reservation_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReservationDetailModelImpl _$$ReservationDetailModelImplFromJson(
  Map<String, dynamic> json,
) => _$ReservationDetailModelImpl(
  driverId: json['driver_id'] as String,
  parkingSpotId: json['parking_spot_id'] as String,
  checkIn: json['check_in'] as String,
  checkOut: json['check_out'] as String,
  status: json['status'] as String,
  totalPrice: (json['total_price'] as num).toDouble(),
);

Map<String, dynamic> _$$ReservationDetailModelImplToJson(
  _$ReservationDetailModelImpl instance,
) => <String, dynamic>{
  'driver_id': instance.driverId,
  'parking_spot_id': instance.parkingSpotId,
  'check_in': instance.checkIn,
  'check_out': instance.checkOut,
  'status': instance.status,
  'total_price': instance.totalPrice,
};
