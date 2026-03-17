import 'package:equatable/equatable.dart';

class ParkingSpotEntity extends Equatable {
  const ParkingSpotEntity({
    required this.id,
    required this.parkingId,
    required this.spotNumber,
    required this.size,
    required this.isAvailable,
    required this.pricePerNight,
  });

  final String id;
  final String parkingId;
  final String spotNumber;
  final String size;
  final bool isAvailable;
  final double pricePerNight;

  @override
  List<Object?> get props => [id, parkingId, spotNumber, size, isAvailable, pricePerNight];
}
