import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/providers.dart';
import '../../../../core/theme/app_colors.dart';

class VehicleScreen extends ConsumerStatefulWidget {
  const VehicleScreen({super.key});

  @override
  ConsumerState<VehicleScreen> createState() => _VehicleScreenState();
}

class _VehicleScreenState extends ConsumerState<VehicleScreen> {
  final TextEditingController _controller = TextEditingController();
  String? _driverId;
  List<String> _plates = [];

  @override
  void initState() {
    super.initState();
    ref.read(currentDriverProvider.future).then((d) async {
      if (d != null && mounted) {
        setState(() => _driverId = d.id);
        final repo = ref.read(vehicleRepositoryProvider);
        final plates = await repo.getPlates(d.id);
        if (mounted) {
          setState(() => _plates = plates);
        }
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _addPlate() async {
    final driverId = _driverId;
    if (driverId == null) return;
    final raw = _controller.text.trim().toUpperCase();
    if (raw.isEmpty) return;
    final repo = ref.read(vehicleRepositoryProvider);
    await repo.addPlate(driverId, raw);
    final plates = await repo.getPlates(driverId);
    if (mounted) {
      setState(() {
        _plates = plates;
        _controller.clear();
      });
    }
  }

  Future<void> _removePlate(String plate) async {
    final driverId = _driverId;
    if (driverId == null) return;
    final repo = ref.read(vehicleRepositoryProvider);
    await repo.removePlate(driverId, plate);
    final plates = await repo.getPlates(driverId);
    if (mounted) {
      setState(() => _plates = plates);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vehicle')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addPlate,
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add),
        label: const Text('Add plate'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Saved plates',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  hintText: 'e.g. ABC-1234',
                  labelText: 'New plate',
                ),
                textCapitalization: TextCapitalization.characters,
                onSubmitted: (_) => _addPlate(),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _plates.isEmpty
                    ? Center(
                        child: Text(
                          'No plates saved yet. Add one with the button below.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: AppColors.onSurfaceVariant),
                        ),
                      )
                    : ListView.builder(
                        itemCount: _plates.length,
                        itemBuilder: (context, index) {
                          final plate = _plates[index];
                          final isPrimary = index == 0;
                          return Card(
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.white,
                                child: Text(plate.isNotEmpty ? plate[0] : '?'),
                              ),
                              title: Text(plate),
                              subtitle: isPrimary
                                  ? const Text(
                                      'Primary vehicle',
                                      style: TextStyle(fontSize: 12),
                                    )
                                  : null,
                              trailing: IconButton(
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () => _removePlate(plate),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
