import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/providers/providers.dart';

class ReservationConfirmationScreen extends ConsumerWidget {
  const ReservationConfirmationScreen({
    super.key,
    required this.parkingId,
    required this.spotId,
    required this.durationMinutes,
    required this.estimatedPrice,
    this.parkingName,
    this.spotNumber,
  });

  final String parkingId;
  final String spotId;
  final int durationMinutes;
  final double estimatedPrice;
  final String? parkingName;
  final String? spotNumber;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final durationLabel = durationMinutes >= 60 ? '${durationMinutes ~/ 60}h' : '${durationMinutes}m';
    return Scaffold(
      appBar: AppBar(title: const Text('Confirm reservation')),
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
                      Text(
                        parkingName ?? 'Parking',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text('Spot ${spotNumber ?? spotId}', style: Theme.of(context).textTheme.bodyLarge),
                      const SizedBox(height: 8),
                      Text('Duration: $durationLabel', style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 16),
                      Text(
                        '€${estimatedPrice.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () async {
                  final driver = await ref.read(currentDriverProvider.future);
                  if (driver == null) return;
                  final repo = ref.read(reservationRepositoryProvider);
                  final reservation = await repo.createReservation(
                    driverId: driver.id,
                    plate: await ref.read(vehicleRepositoryProvider).getPlate(driver.id) ?? 'ABC-1234',
                    parkingSpotId: spotId,
                    checkIn: DateTime.now(),
                    checkOut: DateTime.now().add(Duration(minutes: durationMinutes)),
                    totalPrice: estimatedPrice,
                  );
                  if (!context.mounted) return;
                  context.push(AppRouter.payment, extra: {
                    'reservationId': reservation.id,
                    'amount': estimatedPrice,
                  });
                },
                child: const Text('Confirm & Pay'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
