import '../models/amenity_model.dart';
import '../models/parking_model.dart';
import '../models/parking_spot_model.dart';

abstract class MockData {
  // Near 2400 Amphitheatre Pkwy, Mountain View, CA 94043
  static const double lat = 37.4220;
  static const double lng = -122.0841;

  static final List<ParkingModel> parkings = [
    ParkingModel(
      id: 'parking-1',
      name: 'PARKIATE Amphitheatre',
      address: '2400 Amphitheatre Pkwy, Mountain View, CA',
      status: 'open',
      latitude: lat + 0.0008,
      longitude: lng + 0.0005,
    ),
    ParkingModel(
      id: 'parking-2',
      name: 'Shoreline Garage',
      address: 'Shoreline Blvd, Mountain View, CA',
      status: 'open',
      latitude: lat + 0.0020,
      longitude: lng - 0.0010,
    ),
    ParkingModel(
      id: 'parking-3',
      name: 'Downtown MV Parking',
      address: 'Castro St, Mountain View, CA',
      status: 'open',
      latitude: lat - 0.0030,
      longitude: lng + 0.0020,
    ),
    ParkingModel(
      id: 'parking-4',
      name: 'El Camino Garage',
      address: 'El Camino Real, Mountain View, CA',
      status: 'open',
      latitude: lat - 0.0015,
      longitude: lng - 0.0025,
    ),
    ParkingModel(
      id: 'parking-5',
      name: 'Caltrain Station Parking',
      address: 'San Antonio Rd, Mountain View, CA',
      status: 'open',
      latitude: lat + 0.0040,
      longitude: lng + 0.0030,
    ),
    ParkingModel(
      id: 'parking-6',
      name: 'Castro North Lot',
      address: 'N Castro St, Mountain View, CA',
      status: 'open',
      latitude: lat + 0.0015,
      longitude: lng + 0.0035,
    ),
    ParkingModel(
      id: 'parking-7',
      name: 'Eagle Park Parking',
      address: 'Eagle Park, Mountain View, CA',
      status: 'open',
      latitude: lat - 0.0045,
      longitude: lng - 0.0010,
    ),
  ];

  static List<ParkingSpotModel> spotsByParking(String parkingId) {
    const sizes = ['S', 'M', 'L'];
    return List.generate(12, (i) {
      final n = i + 1;
      final available = n <= 8;
      return ParkingSpotModel(
        id: 'spot-$parkingId-$n',
        parkingId: parkingId,
        spotNumber: 'A${n.toString().padLeft(2, '0')}',
        size: sizes[i % 3],
        isAvailable: available,
        pricePerNight: 15.0 + (i % 3) * 5.0,
      );
    });
  }

  static final List<AmenityModel> amenities = [
    AmenityModel(id: 'amenity-1', name: 'EV Charging', description: 'Electric vehicle charging', price: 5.0),
    AmenityModel(id: 'amenity-2', name: 'Covered', description: 'Covered parking', price: 2.0),
    AmenityModel(id: 'amenity-3', name: 'Security 24/7', description: '24/7 security', price: 0),
  ];

  static List<AmenityModel> amenitiesForSpot(String spotId) => amenities;
  static List<AmenityModel> amenitiesForParking(String parkingId) => amenities;
}
