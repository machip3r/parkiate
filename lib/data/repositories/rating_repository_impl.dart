import '../../domain/entities/rating_entity.dart';
import '../../domain/repositories/rating_repository.dart';

class RatingRepositoryImpl implements RatingRepository {
  final List<RatingEntity> _store = [];

  @override
  Future<List<RatingEntity>> getRatingsForParking(String parkingId) async {
    // In a real impl, you would join rating -> reservation -> parking.
    // For now, return all ratings; ParkingDetails can aggregate as needed once wired.
    await Future.delayed(const Duration(milliseconds: 150));
    return _store.where((r) => r.reservationId.startsWith(parkingId)).toList();
  }

  @override
  Future<RatingEntity?> getRatingForReservation(
      String reservationId, String userId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    try {
      return _store.firstWhere(
        (r) => r.reservationId == reservationId && r.userId == userId,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Future<RatingEntity> submitRating({
    required String userId,
    required String reservationId,
    required String description,
    required int rating,
  }) async {
    await Future.delayed(const Duration(milliseconds: 150));
    final entity = RatingEntity(
      id: 'rating-${DateTime.now().millisecondsSinceEpoch}',
      userId: userId,
      reservationId: reservationId,
      description: description,
      rating: rating,
    );
    _store.removeWhere(
      (r) => r.reservationId == reservationId && r.userId == userId,
    );
    _store.add(entity);
    return entity;
  }
}

