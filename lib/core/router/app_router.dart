import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod/riverpod.dart';
import '../../features/auth/presentation/screens/auth_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/home/presentation/screens/main_shell_screen.dart';
import '../../features/parking/presentation/screens/parking_details_screen.dart';
import '../../features/reservation/presentation/screens/reservation_confirmation_screen.dart';
import '../../features/reservation/presentation/screens/reservation_success_screen.dart';
import '../../features/reservation/presentation/screens/active_parking_session_screen.dart';
import '../../features/reservation/presentation/screens/reservations_screen.dart';
import '../../features/payment/presentation/screens/payment_screen.dart';
import '../../features/vehicle/presentation/screens/vehicle_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String auth = '/auth';
  static const String home = '/home';
  static const String search = '/search';
  static const String reservations = '/reservations';
  static const String vehicle = '/vehicle';
  static const String profile = '/profile';
  static const String parkingDetails = '/parking/:id';
  static const String reservationConfirmation = '/reservation/confirm';
  static const String payment = '/payment';
  static const String reservationSuccess = '/reservation/success';
  static const String activeSession = '/session/active';
  static const String reservationDetail = '/reservation/:id';

  static String parkingDetailsPath(String id) => '/parking/$id';
  static String reservationDetailPath(String id) => '/reservation/$id';

  static GoRouter createRouter(Ref ref) {
    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: splash,
      debugLogDiagnostics: true,
      routes: [
        GoRoute(
          path: splash,
          builder: (_, __) => const SplashScreen(),
        ),
        GoRoute(
          path: onboarding,
          builder: (_, __) => const OnboardingScreen(),
        ),
        GoRoute(
          path: auth,
          builder: (_, __) => const AuthScreen(),
        ),
        StatefulShellRoute.indexedStack(
          builder: (_, __, navigationShell) => MainShellScreen(navigationShell: navigationShell),
          branches: [
            StatefulShellBranch(
              navigatorKey: _shellNavigatorKey,
              routes: [
                GoRoute(
                  path: home,
                  pageBuilder: (_, state) => const NoTransitionPage(
                    child: HomeScreen(),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: search,
                  pageBuilder: (_, __) => const NoTransitionPage(
                    child: SearchScreen(),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: reservations,
                  pageBuilder: (_, __) => const NoTransitionPage(
                    child: ReservationsScreen(),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: vehicle,
                  pageBuilder: (_, __) => const NoTransitionPage(
                    child: VehicleScreen(),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: profile,
                  pageBuilder: (_, __) => const NoTransitionPage(
                    child: ProfileScreen(),
                  ),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: '/parking/:id',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (_, state) {
            final id = state.pathParameters['id']!;
            return ParkingDetailsScreen(parkingId: id);
          },
        ),
        GoRoute(
          path: reservationConfirmation,
          parentNavigatorKey: _rootNavigatorKey,
          builder: (_, state) {
            final extra = state.extra as Map<String, dynamic>?;
            return ReservationConfirmationScreen(
              parkingId: extra?['parkingId'] as String? ?? '',
              spotId: extra?['spotId'] as String? ?? '',
              durationMinutes: extra?['durationMinutes'] as int? ?? 60,
              estimatedPrice: extra?['estimatedPrice'] as double? ?? 0,
            );
          },
        ),
        GoRoute(
          path: payment,
          parentNavigatorKey: _rootNavigatorKey,
          builder: (_, state) {
            final extra = state.extra as Map<String, dynamic>?;
            return PaymentScreen(
              reservationId: extra?['reservationId'] as String? ?? '',
              amount: extra?['amount'] as double? ?? 0,
            );
          },
        ),
        GoRoute(
          path: reservationSuccess,
          parentNavigatorKey: _rootNavigatorKey,
          builder: (_, state) {
            final extra = state.extra as Map<String, dynamic>?;
            return ReservationSuccessScreen(
              reservationId: extra?['reservationId'] as String? ?? '',
            );
          },
        ),
        GoRoute(
          path: activeSession,
          parentNavigatorKey: _rootNavigatorKey,
          builder: (_, __) => const ActiveParkingSessionScreen(),
        ),
      ],
    );
  }
}
