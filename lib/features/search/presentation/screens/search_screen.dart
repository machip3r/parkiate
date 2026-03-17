import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/providers.dart';
import '../../../../domain/entities/parking_entity.dart';
import '../../../../core/router/app_router.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  List<ParkingEntity> _parkings = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(parkingRepositoryProvider);
    const lat = 40.4168;
    const lng = -3.7038;
    final list = await repo.getNearbyParking(lat, lng);
    if (!mounted) return;
    setState(() {
      _parkings = list;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search for parking...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _parkings.length,
              itemBuilder: (_, i) {
                final p = _parkings[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(p.name),
                    subtitle: Text('${p.availableSpotsCount ?? 0} spots • €${p.priceFrom?.toStringAsFixed(1) ?? '—'}/h'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push(AppRouter.parkingDetailsPath(p.id)),
                  ),
                );
              },
            ),
    );
  }
}
