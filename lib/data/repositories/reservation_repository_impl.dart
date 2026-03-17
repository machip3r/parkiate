import '../../domain/entities/reservation_entity.dart';
import '../../domain/repositories/reservation_repository.dart';

class ReservationRepositoryImpl implements ReservationRepository {
  final List<ReservationEntity> _store = [];

  @override
  Future<List<ReservationEntity>> getReservationsByDriver(String driverId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _store.where((r) => r.driverId == driverId).toList();
  }

  @override
  Future<ReservationEntity?> getActiveReservation(String driverId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    try {
      return _store.firstWhere((r) => r.driverId == driverId && r.isActive);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<ReservationEntity> createReservation({
    required String driverId,
    required String plate,
    required String parkingSpotId,
    required DateTime checkIn,
    required DateTime checkOut,
    required double totalPrice,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final id = 'res-${DateTime.now().millisecondsSinceEpoch}';
    final entity = ReservationEntity(
      id: id,
      driverId: driverId,
      plate: plate,
      checkIn: checkIn.toIso8601String(),
      checkOut: checkOut.toIso8601String(),
      status: 'upcoming',
      totalPrice: totalPrice,
      parkingSpotId: parkingSpotId,
      parkingName: 'Parking',
      spotNumber: 'A01',
    );
    _store.add(entity);
    return entity;
  }

  @override
  Future<ReservationEntity?> extendReservation(String reservationId, DateTime newCheckOut, double additionalPrice) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final i = _store.indexWhere((r) => r.id == reservationId);
    if (i < 0) return null;
    final r = _store[i];
    final updated = ReservationEntity(
      id: r.id,
      driverId: r.driverId,
      plate: r.plate,
      checkIn: r.checkIn,
      checkOut: newCheckOut.toIso8601String(),
      status: r.status,
      totalPrice: (r.totalPrice ?? 0) + additionalPrice,
      parkingSpotId: r.parkingSpotId,
      parkingName: r.parkingName,
      spotNumber: r.spotNumber,
    );
    _store[i] = updated;
    return updated;
  }

  @override
  Future<void> endSession(String reservationDetailId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    final i = _store.indexWhere((r) => r.id == reservationDetailId);
    if (i >= 0) {
      final r = _store[i];
      _store[i] = ReservationEntity(
        id: r.id,
        driverId: r.driverId,
        plate: r.plate,
        checkIn: r.checkIn,
        checkOut: r.checkOut,
        status: 'completed',
        totalPrice: r.totalPrice,
        parkingSpotId: r.parkingSpotId,
        parkingName: r.parkingName,
        spotNumber: r.spotNumber,
      );
    }
  }

  @override
  Future<void> cancelReservation(String reservationId) async {
    final i = _store.indexWhere((r) => r.id == reservationId);
    if (i >= 0) {
      final r = _store[i];
      _store[i] = ReservationEntity(
        id: r.id,
        driverId: r.driverId,
        plate: r.plate,
        checkIn: r.checkIn,
        checkOut: r.checkOut,
        status: 'cancelled',
        totalPrice: r.totalPrice,
        parkingSpotId: r.parkingSpotId,
        parkingName: r.parkingName,
        spotNumber: r.spotNumber,
      );
    }
  }
}
