import 'package:freezed_annotation/freezed_annotation.dart';

part 'reservation_amenity_detail_model.freezed.dart';
part 'reservation_amenity_detail_model.g.dart';

@Freezed(fromJson: true, toJson: true)
class ReservationAmenityDetailModel with _$ReservationAmenityDetailModel {
  const factory ReservationAmenityDetailModel({
    required String reservationId,
    required String amenityId,
    required double price,
  }) = _ReservationAmenityDetailModel;

  factory ReservationAmenityDetailModel.fromJson(Map<String, dynamic> json) =>
      _$ReservationAmenityDetailModelFromJson(json);
}
