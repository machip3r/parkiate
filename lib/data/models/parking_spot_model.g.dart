// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parking_spot_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ParkingSpotModelImpl _$$ParkingSpotModelImplFromJson(
  Map<String, dynamic> json,
) => _$ParkingSpotModelImpl(
  id: json['id'] as String,
  parkingId: json['parking_id'] as String,
  spotNumber: json['spot_number'] as String,
  size: json['size'] as String,
  isAvailable: json['is_available'] as bool,
  pricePerNight: (json['price_per_night'] as num).toDouble(),
);

Map<String, dynamic> _$$ParkingSpotModelImplToJson(
  _$ParkingSpotModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'parking_id': instance.parkingId,
  'spot_number': instance.spotNumber,
  'size': instance.size,
  'is_available': instance.isAvailable,
  'price_per_night': instance.pricePerNight,
};
