import 'fare_breakdown.dart';
import 'place.dart';
import 'traffic_level.dart';
import 'vehicle_type.dart';

/// Carries the in-progress ride request across the Phase 3 booking flow:
/// Book Ride -> Vehicle Selection -> Confirm Ride -> Search Driver ->
/// Driver Assigned. Passed between screens via `go_router`'s `extra`.
class RideBooking {
  const RideBooking({
    required this.pickup,
    required this.destination,
    this.distanceKm,
    this.traffic,
    this.vehicle,
    this.fare,
  });

  final Place pickup;
  final Place destination;
  final double? distanceKm;
  final TrafficLevel? traffic;
  final VehicleType? vehicle;
  final FareBreakdown? fare;

  RideBooking copyWith({
    Place? pickup,
    Place? destination,
    double? distanceKm,
    TrafficLevel? traffic,
    VehicleType? vehicle,
    FareBreakdown? fare,
  }) {
    return RideBooking(
      pickup: pickup ?? this.pickup,
      destination: destination ?? this.destination,
      distanceKm: distanceKm ?? this.distanceKm,
      traffic: traffic ?? this.traffic,
      vehicle: vehicle ?? this.vehicle,
      fare: fare ?? this.fare,
    );
  }
}
