import 'package:freezed_annotation/freezed_annotation.dart';

part 'parking_model.freezed.dart';
part 'parking_model.g.dart';

@Freezed(fromJson: true, toJson: true)
class ParkingModel with _$ParkingModel {
  const factory ParkingModel({
    required String id,
    required String name,
    required String address,
    required String status,
    required double latitude,
    required double longitude,
  }) = _ParkingModel;

  factory ParkingModel.fromJson(Map<String, dynamic> json) =>
      _$ParkingModelFromJson(json);
}
