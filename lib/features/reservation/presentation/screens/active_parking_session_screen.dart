import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/providers/providers.dart';

class ActiveParkingSessionScreen extends ConsumerWidget {
  const ActiveParkingSessionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future: ref.read(currentDriverProvider.future).then((d) => d?.id).then((id) {
        if (id == null) return null;
        return ref.read(reservationRepositoryProvider).getActiveReservation(id);
      }),
      builder: (context, snapshot) {
        final reservation = snapshot.data;
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(appBar: AppBar(title: const Text('Active session')), body: const Center(child: CircularProgressIndicator()));
        }
        if (reservation == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Active session')),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.directions_car_outlined, size: 64, color: AppColors.onSurfaceVariant),
                  const SizedBox(height: 16),
                  Text('No active session', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text('Reserve a spot from the map to start.', style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
          );
        }
        final checkIn = reservation.checkIn != null ? DateTime.tryParse(reservation.checkIn!) : null;
        final elapsed = checkIn != null ? DateTime.now().difference(checkIn).inMinutes : 0;
        return Scaffold(
          appBar: AppBar(title: const Text('Active session')),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(reservation.parkingName ?? 'Parking', style: Theme.of(context).textTheme.titleLarge),
                          const SizedBox(height: 8),
                          Text('Spot ${reservation.spotNumber ?? '—'}', style: Theme.of(context).textTheme.bodyLarge),
                          const SizedBox(height: 16),
                          Text('Elapsed: ${elapsed}m', style: Theme.of(context).textTheme.bodyMedium),
                          Text('Est. total: €${reservation.totalPrice?.toStringAsFixed(2) ?? '—'}', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.primary)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Extend time'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () {},
                    child: const Text('Navigate to car'),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () async {
                      await ref.read(reservationRepositoryProvider).endSession(reservation.id);
                      if (!context.mounted) return;
                      context.go(AppRouter.reservations);
                    },
                    child: Text('End session', style: TextStyle(color: AppColors.error)),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
