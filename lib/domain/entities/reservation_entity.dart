import 'package:equatable/equatable.dart';

class ReservationEntity extends Equatable {
  const ReservationEntity({
    required this.id,
    required this.driverId,
    required this.plate,
    this.checkIn,
    this.checkOut,
    this.status,
    this.totalPrice,
    this.parkingSpotId,
    this.parkingName,
    this.spotNumber,
  });

  final String id;
  final String driverId;
  final String plate;
  final String? checkIn;
  final String? checkOut;
  final String? status;
  final double? totalPrice;
  final String? parkingSpotId;
  final String? parkingName;
  final String? spotNumber;

  bool get isActive => status == 'active';
  bool get isUpcoming => status == 'upcoming';
  bool get isPast => status == 'completed' || status == 'expired' || status == 'cancelled';

  @override
  List<Object?> get props => [id, driverId, plate, status];
}
