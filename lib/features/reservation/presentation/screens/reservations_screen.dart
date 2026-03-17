import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/providers/providers.dart';
import '../../../../domain/entities/reservation_entity.dart';

class ReservationsScreen extends ConsumerWidget {
  const ReservationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Reservations'),
          bottom: TabBar(
            tabs: [
              Tab(text: 'Active'),
              Tab(text: 'Upcoming'),
              Tab(text: 'Past'),
            ],
          ),
        ),
        body: FutureBuilder(
          future: ref.read(currentDriverProvider.future).then((d) {
            if (d == null) return <ReservationEntity>[];
            return ref.read(reservationRepositoryProvider).getReservationsByDriver(d.id);
          }),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final all = snapshot.data as List<ReservationEntity>;
            final active = all.where((r) => r.isActive).toList();
            final upcoming = all.where((r) => r.isUpcoming).toList();
            final past = all.where((r) => r.isPast).toList();
            return TabBarView(
              children: [
                _ReservationList(items: active, onTap: (r) => context.push(AppRouter.activeSession)),
                _ReservationList(items: upcoming, onTap: null),
                _ReservationList(items: past, onTap: null),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ReservationList extends StatelessWidget {
  const _ReservationList({required this.items, this.onTap});

  final List<ReservationEntity> items;
  final void Function(ReservationEntity)? onTap;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(
        child: Text(
          'No reservations',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.onSurfaceVariant),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final r = items[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            title: Text(r.parkingName ?? 'Parking'),
            subtitle: Text('Spot ${r.spotNumber ?? '—'} • €${r.totalPrice?.toStringAsFixed(2) ?? '—'}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: onTap != null ? () => onTap!(r) : null,
          ),
        );
      },
    );
  }
}
