import '../entities/reservation_entity.dart';

abstract class ReservationRepository {
  Future<List<ReservationEntity>> getReservationsByDriver(String driverId);
  Future<ReservationEntity?> getActiveReservation(String driverId);
  Future<ReservationEntity> createReservation({
    required String driverId,
    required String plate,
    required String parkingSpotId,
    required DateTime checkIn,
    required DateTime checkOut,
    required double totalPrice,
  });
  Future<ReservationEntity?> extendReservation(String reservationId, DateTime newCheckOut, double additionalPrice);
  Future<void> endSession(String reservationDetailId);
  Future<void> cancelReservation(String reservationId);
}
