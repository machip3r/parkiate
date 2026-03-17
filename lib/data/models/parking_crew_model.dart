import 'package:freezed_annotation/freezed_annotation.dart';

part 'parking_crew_model.freezed.dart';
part 'parking_crew_model.g.dart';

@Freezed(fromJson: true, toJson: true)
class ParkingCrewModel with _$ParkingCrewModel {
  const factory ParkingCrewModel({
    required String parkingId,
    required String userId,
    required String roleId,
  }) = _ParkingCrewModel;

  factory ParkingCrewModel.fromJson(Map<String, dynamic> json) =>
      _$ParkingCrewModelFromJson(json);
}
