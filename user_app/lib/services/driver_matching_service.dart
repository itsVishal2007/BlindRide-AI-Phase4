import '../models/driver.dart';
import '../models/vehicle_type.dart';

/// Simulates matching a ride request to a nearby driver.
///
/// Phase 3 scope note: this is a fixed DEMO roster keyed by vehicle type,
/// standing in for a real Firestore query (`drivers` collection, filtered
/// by vehicle type + proximity + availability) that a later phase will
/// add. [findNearbyDriver] deliberately awaits a short delay so the
/// Search Driver screen's searching animation has something to show.
class DriverMatchingService {
  DriverMatchingService._();

  static const Map<VehicleType, Driver> _demoRoster = {
    VehicleType.bike: Driver(
      name: 'Karthik R.',
      rating: 4.8,
      vehicleNumber: 'TN 22 BA 4521',
      vehicleType: VehicleType.bike,
      arrivalMinutes: 3,
    ),
    VehicleType.auto: Driver(
      name: 'Suresh Kumar',
      rating: 4.6,
      vehicleNumber: 'TN 09 AX 7788',
      vehicleType: VehicleType.auto,
      arrivalMinutes: 5,
    ),
    VehicleType.mini: Driver(
      name: 'Priya Dharshini',
      rating: 4.9,
      vehicleNumber: 'TN 07 CJ 3312',
      vehicleType: VehicleType.mini,
      arrivalMinutes: 7,
    ),
    VehicleType.sedan: Driver(
      name: 'Mohammed Yusuf',
      rating: 4.7,
      vehicleNumber: 'TN 12 DK 9080',
      vehicleType: VehicleType.sedan,
      arrivalMinutes: 8,
    ),
  };

  static Future<Driver> findNearbyDriver(VehicleType vehicle) async {
    await Future<void>.delayed(const Duration(seconds: 3));
    return _demoRoster[vehicle] ?? _demoRoster[VehicleType.mini]!;
  }
}
