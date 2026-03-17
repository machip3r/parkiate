// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parking_spot_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ParkingSpotDetailModelImpl _$$ParkingSpotDetailModelImplFromJson(
  Map<String, dynamic> json,
) => _$ParkingSpotDetailModelImpl(
  parkingSpotId: json['parking_spot_id'] as String,
  amenityId: json['amenity_id'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$$ParkingSpotDetailModelImplToJson(
  _$ParkingSpotDetailModelImpl instance,
) => <String, dynamic>{
  'parking_spot_id': instance.parkingSpotId,
  'amenity_id': instance.amenityId,
  'status': instance.status,
};
