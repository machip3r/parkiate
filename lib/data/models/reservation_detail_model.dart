import 'package:freezed_annotation/freezed_annotation.dart';

part 'reservation_detail_model.freezed.dart';
part 'reservation_detail_model.g.dart';

@Freezed(fromJson: true, toJson: true)
class ReservationDetailModel with _$ReservationDetailModel {
  const factory ReservationDetailModel({
    required String driverId,
    required String parkingSpotId,
    required String checkIn,
    required String checkOut,
    required String status,
    required double totalPrice,
  }) = _ReservationDetailModel;

  factory ReservationDetailModel.fromJson(Map<String, dynamic> json) =>
      _$ReservationDetailModelFromJson(json);
}
