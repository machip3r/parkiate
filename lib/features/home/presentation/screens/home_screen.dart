import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/providers/providers.dart';
import '../../../../domain/entities/parking_entity.dart';
import '../../../parking/presentation/widgets/parking_preview_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final MapController _mapController = MapController();
  bool _loadingLocation = true;
  bool _loadingParking = false;
  Position? _userPosition;
  List<ParkingEntity> _parkings = [];

  static const _locationTimeout = Duration(seconds: 5);

  @override
  void initState() {
    super.initState();
    _initLocationAndMap();
  }

  /// Get current location first (with timeout), then show map centered there and load parking.
  Future<void> _initLocationAndMap() async {
    const fallbackLat = AppConstants.defaultLatitude;
    const fallbackLng = AppConstants.defaultLongitude;

    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled && mounted) {
        setState(() => _loadingLocation = false);
        _loadParkingData(fallbackLat, fallbackLng);
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        if (mounted) {
          setState(() => _loadingLocation = false);
        }
        _loadParkingData(fallbackLat, fallbackLng);
        return;
      }
      // Prefer last known position for faster first paint, then get current.
      Position? position = await Geolocator.getLastKnownPosition();
      position ??=
          await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.medium,
            ),
          ).timeout(
            _locationTimeout,
            onTimeout: () => throw TimeoutException('Location timeout'),
          );
      if (!mounted) return;
      setState(() {
        _userPosition = position;
        _loadingLocation = false;
      });
      _loadParkingData(position.latitude, position.longitude);
    } catch (_) {
      if (mounted) {
        setState(() => _loadingLocation = false);
      }
      _loadParkingData(fallbackLat, fallbackLng);
    }
  }

  void _loadParkingData(double lat, double lng) {
    final repo = ref.read(parkingRepositoryProvider);
    if (!mounted) return;
    setState(() => _loadingParking = true);
    repo
        .getNearbyParking(lat, lng)
        .then((list) {
          if (!mounted) return;
          setState(() {
            _parkings = list;
            _loadingParking = false;
          });
        })
        .catchError((_) {
          if (mounted) {
            setState(() => _loadingParking = false);
          }
        });
  }

  LatLng get _center {
    if (_userPosition != null) {
      return LatLng(_userPosition!.latitude, _userPosition!.longitude);
    }
    return const LatLng(
      AppConstants.defaultLatitude,
      AppConstants.defaultLongitude,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _center,
              initialZoom: AppConstants.defaultZoom,
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all,
              ),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.parkiate',
                tileBuilder: isDark ? _darkModeTileBuilder : null,
              ),
              if (_userPosition != null)
                CircleLayer(
                  circles: [
                    CircleMarker(
                      point: LatLng(
                        _userPosition!.latitude,
                        _userPosition!.longitude,
                      ),
                      useRadiusInMeter: true,
                      radius: 80,
                      color: AppColors.primary.withValues(alpha: 0.25),
                      borderColor: AppColors.primary,
                      borderStrokeWidth: 3,
                    ),
                  ],
                ),
              MarkerLayer(
                markers: _parkings.map((p) {
                  final count = p.availableSpotsCount ?? 0;
                  Color color = AppColors.spotFull;
                  if (count > 5) {
                    color = AppColors.spotMany;
                  } else if (count > 0) {
                    color = AppColors.spotFew;
                  }
                  return Marker(
                    point: LatLng(p.latitude, p.longitude),
                    width: 40,
                    height: 40,
                    child: GestureDetector(
                      onTap: () {
                        try {
                          _mapController.move(
                            LatLng(p.latitude, p.longitude),
                            _mapController.camera.zoom,
                          );
                        } catch (_) {}
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.3),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.local_parking,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
          if (_loadingLocation)
            Positioned(
              top: MediaQuery.of(context).padding.top + 8,
              left: 16,
              right: 16,
              child: Material(
                color: Colors.transparent,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Locating you…',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          if (!_loadingLocation && _loadingParking)
            const Positioned(
              top: 100,
              left: 0,
              right: 0,
              child: Center(
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        SizedBox(width: 12),
                        Text('Loading parking...'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          if (!_loadingLocation)
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: _HomeHeader(theme: theme, isDark: isDark),
            ),
          if (!_loadingLocation && _userPosition != null)
            Positioned(
              right: 16,
              bottom: 120,
              child: SafeArea(
                child: FloatingActionButton.small(
                  heroTag: 'location',
                  onPressed: () {
                    try {
                      final zoom = _mapController.camera.zoom;
                      _mapController.move(
                        LatLng(
                          _userPosition!.latitude,
                          _userPosition!.longitude,
                        ),
                        zoom,
                      );
                    } catch (_) {}
                  },
                  child: const Icon(Icons.my_location),
                ),
              ),
            ),
          if (!_loadingLocation && _parkings.isNotEmpty)
            DraggableScrollableSheet(
              initialChildSize: 0.22,
              minChildSize: 0.18,
              // Stop just below the fixed header (title + search bar)
              maxChildSize: 0.82,
              builder: (context, scrollController) {
                return Container(
                  decoration: BoxDecoration(
                    color: theme.cardTheme.color ?? theme.colorScheme.surface,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(
                          alpha: isDark ? 0.7 : 0.12,
                        ),
                        blurRadius: 12,
                        offset: const Offset(0, -4),
                      ),
                    ],
                  ),
                  child: ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                    itemCount: _parkings.length,
                    itemBuilder: (context, index) {
                      final p = _parkings[index];
                      return GestureDetector(
                        onTap: () {
                          try {
                            _mapController.move(
                              LatLng(p.latitude, p.longitude),
                              _mapController.camera.zoom,
                            );
                          } catch (_) {}
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ParkingPreviewCard(
                            parking: p,
                            onViewDetails: () {
                              context.push(AppRouter.parkingDetailsPath(p.id));
                            },
                            onReserve: () {
                              context.push(AppRouter.parkingDetailsPath(p.id));
                            },
                            onDismiss: () {
                              // no-op for list drawer
                            },
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

Widget _darkModeTileBuilder(
  BuildContext context,
  Widget tileWidget,
  TileImage tile,
) {
  return ColorFiltered(
    colorFilter: const ColorFilter.matrix(<double>[
      -0.2126, -0.7152, -0.0722, 0, 255, // Red channel
      -0.2126, -0.7152, -0.0722, 0, 255, // Green channel
      -0.2126, -0.7152, -0.0722, 0, 255, // Blue channel
      0, 0, 0, 1, 0, // Alpha channel
    ]),
    child: tileWidget,
  );
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.theme, required this.isDark});

  final ThemeData theme;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            theme.colorScheme.surface,
            theme.colorScheme.surface.withValues(alpha: 0.9),
            theme.colorScheme.surface.withValues(alpha: 0.75),
          ],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('PARKIATE', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: theme.cardTheme.color ?? theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: isDark ? 0.6 : 0.08,
                      ),
                      blurRadius: 12,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: TextField(
                  readOnly: true,
                  onTap: () => context.go(AppRouter.search),
                  decoration: const InputDecoration(
                    hintText: 'Search for parking...',
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
