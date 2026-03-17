import '../entities/rating_entity.dart';

abstract class RatingRepository {
  Future<List<RatingEntity>> getRatingsForParking(String parkingId);
  Future<RatingEntity?> getRatingForReservation(String reservationId, String userId);
  Future<RatingEntity> submitRating({
    required String userId,
    required String reservationId,
    required String description,
    required int rating,
  });
}

