# PARKIATE

A production-ready Flutter mobile app for **parking reservation**: find nearby parking, reserve spots, pay in-app, and manage sessions.

## Architecture

- **Clean Architecture**: `presentation` → `domain` → `data`
- **State**: Riverpod
- **Navigation**: go_router (with bottom nav shell)
- **Models**: freezed + json_serializable (aligned with existing backend schema)

## Project structure

```
lib/
├── core/           # theme, constants, utils, router, providers
├── data/           # models (DB schema), repositories, datasources
├── domain/         # entities, repository interfaces
└── features/
    ├── auth/       # splash, onboarding, sign-in
    ├── home/       # map, main shell, bottom nav
    ├── map/        # (used from home)
    ├── parking/    # details, preview card
    ├── reservation/# confirm, success, active session, list
    ├── payment/    # payment screen
    ├── vehicle/    # plate management
    ├── profile/    # profile, settings, logout
    └── search/     # search screen
```

## Setup

1. **Dependencies**
   ```bash
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   ```

2. **Map**
   - The app uses [flutter_map](https://pub.dev/packages/flutter_map) with OpenStreetMap tiles (no API keys required). For production, check [tile server usage policy](https://operations.osmfoundation.org/policies/tiles/) and consider a dedicated tile provider.

3. **Run**
   ```bash
   flutter run
   ```

## Main flow

1. **Splash** → onboarding (first time) or auth or home  
2. **Auth** → Google / Apple / Email (mock: any option signs in)  
3. **Home** → map with parking markers (green / yellow / red by availability)  
4. Tap marker → **ParkingPreviewCard** (bottom sheet) → View details or Reserve  
5. **Parking details** → duration, amenities, price → Reserve  
6. **Reservation confirm** → Confirm & pay  
7. **Payment** → Apple Pay / Google Pay / Card (mock)  
8. **Reservation success** → Navigate or View reservation  
9. **Reservations** tab → Active / Upcoming / Past  
10. **Vehicle** → save license plate (used for new reservations)  
11. **Profile** → payment methods, driver info, notifications, support, logout  

## Backend schema (do not modify)

Data layer follows the existing schema: `user`, `role`, `parking`, `parking_spot`, `amenity`, `driver`, `reservation`, `timetable`, `reservation_detail`, `parking_spot_detail`, `reservation_amenity_detail`, `parking_crew`.  
Models live in `lib/data/models/` and map 1:1 to these tables (with snake_case JSON via `field_rename: snake`).

## Mock data

Repositories use in-memory / local mock data so the app runs without a backend. Replace `*RepositoryImpl` with real API calls when integrating.

## License

Proprietary.
