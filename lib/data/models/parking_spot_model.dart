import 'package:freezed_annotation/freezed_annotation.dart';

part 'parking_spot_model.freezed.dart';
part 'parking_spot_model.g.dart';

@Freezed(fromJson: true, toJson: true)
class ParkingSpotModel with _$ParkingSpotModel {
  const factory ParkingSpotModel({
    required String id,
    required String parkingId,
    required String spotNumber,
    required String size,
    required bool isAvailable,
    required double pricePerNight,
  }) = _ParkingSpotModel;

  factory ParkingSpotModel.fromJson(Map<String, dynamic> json) =>
      _$ParkingSpotModelFromJson(json);
}
