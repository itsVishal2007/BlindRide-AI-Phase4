import 'traffic_level.dart';
import 'vehicle_type.dart';

/// Line-item breakdown of a fare estimate produced by [FareService], so
/// screens can display "Base Fare / Distance Charge / Traffic Charge /
/// Final Estimated Fare" without recomputing anything themselves.
class FareBreakdown {
  const FareBreakdown({
    required this.vehicle,
    required this.distanceKm,
    required this.traffic,
    required this.baseFare,
    required this.distanceCharge,
    required this.trafficCharge,
    required this.totalFare,
  });

  final VehicleType vehicle;
  final double distanceKm;
  final TrafficLevel traffic;

  /// Flat starting fare for the chosen vehicle.
  final double baseFare;

  /// `distanceKm * perKmRate`, before the traffic multiplier.
  final double distanceCharge;

  /// The extra amount added on top of (base + distance) once the traffic
  /// multiplier is applied. `totalFare - (baseFare + distanceCharge)`.
  final double trafficCharge;

  /// `(baseFare + distanceCharge) * traffic.multiplier`, rounded to the
  /// nearest rupee.
  final double totalFare;

  String get formattedTotal => '₹${totalFare.toStringAsFixed(0)}';
  String get formattedBase => '₹${baseFare.toStringAsFixed(0)}';
  String get formattedDistanceCharge => '₹${distanceCharge.toStringAsFixed(0)}';
  String get formattedTrafficCharge => '₹${trafficCharge.toStringAsFixed(0)}';
  String get formattedDistance => '${distanceKm.toStringAsFixed(1)} km';
}
