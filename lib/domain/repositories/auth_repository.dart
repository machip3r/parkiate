import '../entities/driver_entity.dart';

abstract class AuthRepository {
  Future<DriverEntity?> getCurrentDriver();
  Future<DriverEntity?> signInWithGoogle();
  Future<DriverEntity?> signInWithApple();
  Future<DriverEntity?> signInWithEmail(String email, String password);
  Future<void> signOut();
  Future<bool> hasCompletedOnboarding();
  Future<void> setOnboardingComplete();
  Stream<DriverEntity?> get authStateChanges;
}
