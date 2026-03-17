import 'package:equatable/equatable.dart';

class RatingEntity extends Equatable {
  const RatingEntity({
    required this.id,
    required this.userId,
    required this.reservationId,
    required this.description,
    required this.rating,
  });

  final String id;
  final String userId;
  final String reservationId;
  final String description;
  final int rating; // 1–5

  @override
  List<Object?> get props => [id, userId, reservationId, rating];
}

