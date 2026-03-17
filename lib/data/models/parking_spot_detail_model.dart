import 'package:freezed_annotation/freezed_annotation.dart';

part 'parking_spot_detail_model.freezed.dart';
part 'parking_spot_detail_model.g.dart';

@Freezed(fromJson: true, toJson: true)
class ParkingSpotDetailModel with _$ParkingSpotDetailModel {
  const factory ParkingSpotDetailModel({
    required String parkingSpotId,
    required String amenityId,
    required String status,
  }) = _ParkingSpotDetailModel;

  factory ParkingSpotDetailModel.fromJson(Map<String, dynamic> json) =>
      _$ParkingSpotDetailModelFromJson(json);
}
