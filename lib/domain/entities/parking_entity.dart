import 'package:equatable/equatable.dart';

class ParkingEntity extends Equatable {
  const ParkingEntity({
    required this.id,
    required this.name,
    required this.address,
    required this.status,
    required this.latitude,
    required this.longitude,
    this.availableSpotsCount,
    this.rating,
    this.priceFrom,
  });

  final String id;
  final String name;
  final String address;
  final String status;
  final double latitude;
  final double longitude;
  final int? availableSpotsCount;
  final double? rating;
  final double? priceFrom;

  @override
  List<Object?> get props => [id, name, address, status, latitude, longitude];
}
