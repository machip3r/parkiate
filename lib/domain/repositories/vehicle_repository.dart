abstract class VehicleRepository {
  // Legacy single-plate methods (use first plate as primary)
  Future<String?> getPlate(String driverId);
  Future<void> setPlate(String driverId, String plate);

  // Multi-plate support
  Future<List<String>> getPlates(String driverId);
  Future<void> addPlate(String driverId, String plate);
  Future<void> removePlate(String driverId, String plate);
}
