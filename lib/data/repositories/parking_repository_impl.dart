import '../../domain/entities/amenity_entity.dart';
import '../../domain/entities/parking_entity.dart';
import '../../domain/entities/parking_spot_entity.dart';
import '../../domain/repositories/parking_repository.dart';
import '../models/amenity_model.dart';
import '../models/parking_model.dart';
import '../models/parking_spot_model.dart';
import 'mock_data.dart';

class ParkingRepositoryImpl implements ParkingRepository {
  @override
  Future<List<ParkingEntity>> getNearbyParking(double lat, double lng, {double radiusKm = 5.0}) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return MockData.parkings.map(_toEntity).toList();
  }

  @override
  Future<ParkingEntity?> getParkingById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final model = MockData.parkings.firstWhere((p) => p.id == id);
      return _toEntity(model);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<ParkingSpotEntity>> getSpotsByParkingId(String parkingId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return MockData.spotsByParking(parkingId).map(_spotToEntity).toList();
  }

  @override
  Future<List<AmenityEntity>> getAmenitiesForSpot(String parkingSpotId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return MockData.amenitiesForSpot(parkingSpotId).map(_amenityToEntity).toList();
  }

  @override
  Future<List<AmenityEntity>> getAmenitiesForParking(String parkingId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return MockData.amenitiesForParking(parkingId).map(_amenityToEntity).toList();
  }

  ParkingEntity _toEntity(ParkingModel m) {
    final spots = MockData.spotsByParking(m.id);
    final available = spots.where((s) => s.isAvailable).length;
    final priceFrom = spots.isEmpty ? 0.0 : spots.map((s) => s.pricePerNight).reduce((a, b) => a < b ? a : b);
    return ParkingEntity(
      id: m.id,
      name: m.name,
      address: m.address,
      status: m.status,
      latitude: m.latitude,
      longitude: m.longitude,
      availableSpotsCount: available,
      rating: 4.5,
      priceFrom: priceFrom,
    );
  }

  ParkingSpotEntity _spotToEntity(ParkingSpotModel s) => ParkingSpotEntity(
        id: s.id,
        parkingId: s.parkingId,
        spotNumber: s.spotNumber,
        size: s.size,
        isAvailable: s.isAvailable,
        pricePerNight: s.pricePerNight,
      );

  AmenityEntity _amenityToEntity(AmenityModel a) => AmenityEntity(
        id: a.id,
        name: a.name,
        description: a.description,
        price: a.price,
      );
}
