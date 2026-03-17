import '../../domain/entities/driver_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../models/driver_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._local);

  final AuthLocalDatasource _local;

  DriverEntity? _currentDriver;

  @override
  Future<DriverEntity?> getCurrentDriver() async {
    if (_currentDriver != null) return _currentDriver;
    final driverId = await _local.getDriverId();
    if (driverId == null) return null;
    _currentDriver = _driverFromId(driverId);
    return _currentDriver;
  }

  @override
  Future<DriverEntity?> signInWithGoogle() async {
    _currentDriver = _driverFromId('driver-1');
    await _local.saveDriverId('driver-1');
    await _local.saveTokens('mock-token', 'mock-refresh');
    return _currentDriver;
  }

  @override
  Future<DriverEntity?> signInWithApple() async {
    _currentDriver = _driverFromId('driver-1');
    await _local.saveDriverId('driver-1');
    await _local.saveTokens('mock-token', 'mock-refresh');
    return _currentDriver;
  }

  @override
  Future<DriverEntity?> signInWithEmail(String email, String password) async {
    _currentDriver = _driverFromId('driver-1');
    await _local.saveDriverId('driver-1');
    await _local.saveTokens('mock-token', 'mock-refresh');
    return _currentDriver;
  }

  @override
  Future<void> signOut() async {
    _currentDriver = null;
    await _local.clearTokens();
  }

  @override
  Future<bool> hasCompletedOnboarding() => _local.getOnboardingComplete();

  @override
  Future<void> setOnboardingComplete() => _local.setOnboardingComplete(true);

  @override
  Stream<DriverEntity?> get authStateChanges =>
      Stream.fromFuture(getCurrentDriver()).asyncExpand((d) => Stream.value(d));

  DriverEntity _driverFromId(String id) {
    final model = DriverModel(id: id, name: 'Demo Driver', email: 'driver@parkiate.com', phone: '+34600000000');
    return DriverEntity(id: model.id, name: model.name, email: model.email, phone: model.phone);
  }
}
