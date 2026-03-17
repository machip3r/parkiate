// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parking_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ParkingModelImpl _$$ParkingModelImplFromJson(Map<String, dynamic> json) =>
    _$ParkingModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      status: json['status'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$$ParkingModelImplToJson(_$ParkingModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'status': instance.status,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };
