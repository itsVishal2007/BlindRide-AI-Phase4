import 'vehicle_type.dart';

/// A driver matched to a ride request. Phase 3 scope note: populated with
/// DEMO data by [DriverMatchingService] — a later phase will replace that
/// with a live Firestore query against the `drivers` collection.
class Driver {
  const Driver({
    required this.name,
    required this.rating,
    required this.vehicleNumber,
    required this.vehicleType,
    required this.arrivalMinutes,
  });

  final String name;
  final double rating;
  final String vehicleNumber;
  final VehicleType vehicleType;
  final int arrivalMinutes;

  String get formattedRating => rating.toStringAsFixed(1);
}
