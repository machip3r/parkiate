// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parking_crew_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ParkingCrewModelImpl _$$ParkingCrewModelImplFromJson(
  Map<String, dynamic> json,
) => _$ParkingCrewModelImpl(
  parkingId: json['parking_id'] as String,
  userId: json['user_id'] as String,
  roleId: json['role_id'] as String,
);

Map<String, dynamic> _$$ParkingCrewModelImplToJson(
  _$ParkingCrewModelImpl instance,
) => <String, dynamic>{
  'parking_id': instance.parkingId,
  'user_id': instance.userId,
  'role_id': instance.roleId,
};
