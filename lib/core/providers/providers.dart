import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../router/app_router.dart';
import '../../data/datasources/auth_local_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/parking_repository_impl.dart';
import '../../data/repositories/payment_repository_impl.dart';
import '../../data/repositories/reservation_repository_impl.dart';
import '../../data/repositories/vehicle_repository_impl.dart';
import '../../data/repositories/rating_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/parking_repository.dart';
import '../../domain/repositories/payment_repository.dart';
import '../../domain/repositories/reservation_repository.dart';
import '../../domain/repositories/vehicle_repository.dart';
import '../../domain/repositories/rating_repository.dart';
import '../constants/app_constants.dart';

final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) {
  return SharedPreferences.getInstance();
});

final authLocalDatasourceProvider = Provider<AuthLocalDatasource>((ref) {
  return AuthLocalDatasourceImpl();
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final local = ref.watch(authLocalDatasourceProvider);
  return AuthRepositoryImpl(local);
});

final parkingRepositoryProvider = Provider<ParkingRepository>((ref) {
  return ParkingRepositoryImpl();
});

final reservationRepositoryProvider = Provider<ReservationRepository>((ref) {
  return ReservationRepositoryImpl();
});

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  return PaymentRepositoryImpl();
});

final vehicleRepositoryProvider = Provider<VehicleRepository>((ref) {
  return VehicleRepositoryImpl();
});

final ratingRepositoryProvider = Provider<RatingRepository>((ref) {
  return RatingRepositoryImpl();
});

/// App-wide theme mode (light / dark / system) with persistence.
class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier(Ref ref) : super(ThemeMode.system) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(AppConstants.keyThemeMode);
    if (value == 'light') {
      state = ThemeMode.light;
    } else if (value == 'dark') {
      state = ThemeMode.dark;
    } else {
      state = ThemeMode.system;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    final prefs = await SharedPreferences.getInstance();
    switch (mode) {
      case ThemeMode.light:
        await prefs.setString(AppConstants.keyThemeMode, 'light');
        break;
      case ThemeMode.dark:
        await prefs.setString(AppConstants.keyThemeMode, 'dark');
        break;
      case ThemeMode.system:
        await prefs.setString(AppConstants.keyThemeMode, 'system');
        break;
    }
  }
}

final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier(ref);
});

final currentDriverProvider = FutureProvider((ref) async {
  final repo = ref.watch(authRepositoryProvider);
  return repo.getCurrentDriver();
});

final onboardingCompleteProvider = FutureProvider<bool>((ref) async {
  final repo = ref.watch(authRepositoryProvider);
  return repo.hasCompletedOnboarding();
});

final goRouterProvider = Provider<GoRouter>((ref) => AppRouter.createRouter(ref));
