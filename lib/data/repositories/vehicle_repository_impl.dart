import 'dart:convert';
import '../../core/constants/app_constants.dart';
import '../../domain/repositories/vehicle_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class VehicleRepositoryImpl implements VehicleRepository {
  VehicleRepositoryImpl([SharedPreferences? prefs]) : _prefs = prefs;

  SharedPreferences? _prefs;

  Future<SharedPreferences> get _storage async =>
      _prefs ??= await SharedPreferences.getInstance();

  String _key(String driverId) => '${AppConstants.keyPlate}_$driverId';

  Future<List<String>> _loadPlates(String driverId) async {
    final s = await _storage;
    final raw = s.getString(_key(driverId));
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded.map((e) => e.toString()).toList();
    } catch (_) {
      // Backwards compatibility: previously stored as a single string
      return [raw];
    }
  }

  Future<void> _savePlates(String driverId, List<String> plates) async {
    final s = await _storage;
    await s.setString(_key(driverId), jsonEncode(plates));
  }

  @override
  Future<String?> getPlate(String driverId) async {
    final plates = await _loadPlates(driverId);
    if (plates.isEmpty) return null;
    return plates.first;
  }

  @override
  Future<void> setPlate(String driverId, String plate) async {
    // Replace all with a single primary plate for legacy calls
    await _savePlates(driverId, [plate.trim().toUpperCase()]);
  }

  @override
  Future<List<String>> getPlates(String driverId) => _loadPlates(driverId);

  @override
  Future<void> addPlate(String driverId, String plate) async {
    final normalized = plate.trim().toUpperCase();
    if (normalized.isEmpty) return;
    final plates = await _loadPlates(driverId);
    if (!plates.contains(normalized)) {
      plates.insert(0, normalized);
      await _savePlates(driverId, plates);
    }
  }

  @override
  Future<void> removePlate(String driverId, String plate) async {
    final plates = await _loadPlates(driverId);
    plates.removeWhere((p) => p.toUpperCase() == plate.trim().toUpperCase());
    await _savePlates(driverId, plates);
  }
}
