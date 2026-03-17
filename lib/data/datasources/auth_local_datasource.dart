import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';

abstract class AuthLocalDatasource {
  Future<void> saveTokens(String accessToken, String refreshToken);
  Future<String?> getAccessToken();
  Future<void> clearTokens();
  Future<void> saveDriverId(String driverId);
  Future<String?> getDriverId();
  Future<bool> getOnboardingComplete();
  Future<void> setOnboardingComplete(bool value);
}

class AuthLocalDatasourceImpl implements AuthLocalDatasource {
  AuthLocalDatasourceImpl({
    FlutterSecureStorage? secureStorage,
    SharedPreferences? prefs,
  })  : _storage = secureStorage ?? const FlutterSecureStorage(),
        _prefs = prefs;

  final FlutterSecureStorage _storage;
  SharedPreferences? _prefs;

  @override
  Future<void> saveTokens(String accessToken, String refreshToken) async {
    await _storage.write(key: AppConstants.keyAccessToken, value: accessToken);
    await _storage.write(key: AppConstants.keyRefreshToken, value: refreshToken);
  }

  @override
  Future<String?> getAccessToken() => _storage.read(key: AppConstants.keyAccessToken);

  @override
  Future<void> clearTokens() async {
    await _storage.delete(key: AppConstants.keyAccessToken);
    await _storage.delete(key: AppConstants.keyRefreshToken);
    await _storage.delete(key: AppConstants.keyDriverId);
  }

  @override
  Future<void> saveDriverId(String driverId) =>
      _storage.write(key: AppConstants.keyDriverId, value: driverId);

  @override
  Future<String?> getDriverId() => _storage.read(key: AppConstants.keyDriverId);

  Future<SharedPreferences> get _prefsAsync async =>
      _prefs ??= await SharedPreferences.getInstance();

  @override
  Future<bool> getOnboardingComplete() async {
    final prefs = await _prefsAsync;
    return prefs.getBool(AppConstants.keyOnboardingComplete) ?? false;
  }

  @override
  Future<void> setOnboardingComplete(bool value) async {
    final prefs = await _prefsAsync;
    await prefs.setBool(AppConstants.keyOnboardingComplete, value);
  }
}
