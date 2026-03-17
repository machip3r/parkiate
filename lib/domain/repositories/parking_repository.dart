import '../entities/amenity_entity.dart';
import '../entities/parking_entity.dart';
import '../entities/parking_spot_entity.dart';

abstract class ParkingRepository {
  Future<List<ParkingEntity>> getNearbyParking(double lat, double lng, {double radiusKm = 5.0});
  Future<ParkingEntity?> getParkingById(String id);
  Future<List<ParkingSpotEntity>> getSpotsByParkingId(String parkingId);
  Future<List<AmenityEntity>> getAmenitiesForSpot(String parkingSpotId);
  Future<List<AmenityEntity>> getAmenitiesForParking(String parkingId);
}
