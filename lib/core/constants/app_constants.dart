/// App-wide constants.
abstract class AppConstants {
  static const String appName = 'PARKIATE';

  // Storage keys
  static const String keyAccessToken = 'access_token';
  static const String keyRefreshToken = 'refresh_token';
  static const String keyUserId = 'user_id';
  static const String keyDriverId = 'driver_id';
  static const String keyOnboardingComplete = 'onboarding_complete';
  static const String keyPlate = 'plate';
  static const String keyThemeMode = 'theme_mode'; // 'system' | 'light' | 'dark'

  // Map
  // 2400 Amphitheatre Pkwy, Mountain View, CA 94043
  static const double defaultLatitude = 37.4220;
  static const double defaultLongitude = -122.0841;
  static const double defaultZoom = 14.0;
  static const double nearbyRadiusKm = 5.0;

  // Duration options (minutes)
  static const List<int> durationOptions = [30, 60, 120, 240];

  // Reservation status (from schema: reservation_detail.status)
  static const String statusActive = 'active';
  static const String statusUpcoming = 'upcoming';
  static const String statusCompleted = 'completed';
  static const String statusExpired = 'expired';
  static const String statusCancelled = 'cancelled';
}
