// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reservation_amenity_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReservationAmenityDetailModelImpl
_$$ReservationAmenityDetailModelImplFromJson(Map<String, dynamic> json) =>
    _$ReservationAmenityDetailModelImpl(
      reservationId: json['reservation_id'] as String,
      amenityId: json['amenity_id'] as String,
      price: (json['price'] as num).toDouble(),
    );

Map<String, dynamic> _$$ReservationAmenityDetailModelImplToJson(
  _$ReservationAmenityDetailModelImpl instance,
) => <String, dynamic>{
  'reservation_id': instance.reservationId,
  'amenity_id': instance.amenityId,
  'price': instance.price,
};
