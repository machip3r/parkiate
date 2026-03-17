import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/providers/providers.dart';
import '../../../../domain/entities/amenity_entity.dart';
import '../../../../domain/entities/parking_entity.dart';
import '../../../../domain/entities/parking_spot_entity.dart';

class ParkingDetailsScreen extends ConsumerStatefulWidget {
  const ParkingDetailsScreen({super.key, required this.parkingId});

  final String parkingId;

  @override
  ConsumerState<ParkingDetailsScreen> createState() => _ParkingDetailsScreenState();
}

class _ParkingDetailsScreenState extends ConsumerState<ParkingDetailsScreen> {
  ParkingEntity? _parking;
  List<ParkingSpotEntity> _spots = [];
  List<AmenityEntity> _amenities = [];
  bool _loading = true;
  int _selectedDurationIndex = 1; // 1h default
  ParkingSpotEntity? _selectedSpot;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(parkingRepositoryProvider);
    final parking = await repo.getParkingById(widget.parkingId);
    final spots = await repo.getSpotsByParkingId(widget.parkingId);
    final amenities = await repo.getAmenitiesForParking(widget.parkingId);
    if (!mounted) return;
    setState(() {
      _parking = parking;
      _spots = spots.where((s) => s.isAvailable).toList();
      _amenities = amenities;
      _loading = false;
      _selectedSpot = _spots.isNotEmpty ? _spots.first : null;
    });
  }

  double get _estimatedPrice {
    if (_selectedSpot == null) return 0;
    final minutes = AppConstants.durationOptions[_selectedDurationIndex.clamp(0, AppConstants.durationOptions.length - 1)];
    return _selectedSpot!.pricePerNight * (minutes / 60) / 24;
  }

  void _reserve() {
    if (_selectedSpot == null || _parking == null) return;
    final durationMinutes = AppConstants.durationOptions[_selectedDurationIndex];
    context.push(AppRouter.reservationConfirmation, extra: {
      'parkingId': widget.parkingId,
      'spotId': _selectedSpot!.id,
      'durationMinutes': durationMinutes,
      'estimatedPrice': _estimatedPrice,
      'parkingName': _parking!.name,
      'spotNumber': _selectedSpot!.spotNumber,
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Parking')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (_parking == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Parking')),
        body: const Center(child: Text('Parking not found')),
      );
    }
    final p = _parking!;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(p.name),
              background: Container(
                color: AppColors.surfaceVariant,
                child: Placeholder(
                  child: Center(
                    child: Icon(Icons.local_parking, size: 64, color: AppColors.onSurfaceVariant),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star, size: 20, color: AppColors.warning),
                      const SizedBox(width: 6),
                      Text('${p.rating ?? 4.5}', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(width: 16),
                      Icon(Icons.location_on_outlined, size: 20, color: AppColors.onSurfaceVariant),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          p.address,
                          style: Theme.of(context).textTheme.bodyMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Duration',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: List.generate(
                      AppConstants.durationOptions.length,
                      (i) {
                        final m = AppConstants.durationOptions[i];
                        final label = m >= 60 ? '${m ~/ 60}h' : '${m}m';
                        final selected = _selectedDurationIndex == i;
                        return ChoiceChip(
                          label: Text(label),
                          selected: selected,
                          onSelected: (_) => setState(() => _selectedDurationIndex = i),
                          selectedColor: AppColors.primary.withValues(alpha: 0.2),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Amenities',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  if (_amenities.isEmpty)
                    Text('No amenities', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.onSurfaceVariant))
                  else
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _amenities.map((a) => Chip(label: Text(a.name))).toList(),
                    ),
                  const SizedBox(height: 24),
                  Text(
                    'Estimated price',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    '€${_estimatedPrice.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.primary),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _spots.isEmpty ? null : _reserve,
                      child: Text(_spots.isEmpty ? 'Parking full' : 'Reserve spot'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
