import 'package:freezed_annotation/freezed_annotation.dart';

part 'reservation_model.freezed.dart';
part 'reservation_model.g.dart';

@Freezed(fromJson: true, toJson: true)
class ReservationModel with _$ReservationModel {
  const factory ReservationModel({
    required String id,
    required String driverId,
    required String plate,
  }) = _ReservationModel;

  factory ReservationModel.fromJson(Map<String, dynamic> json) =>
      _$ReservationModelFromJson(json);
}
