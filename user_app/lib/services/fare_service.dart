import '../models/fare_breakdown.dart';
import '../models/traffic_level.dart';
import '../models/vehicle_type.dart';

/// Computes ride fares for every [VehicleType].
///
/// Formula:
/// ```
/// Fare = (Base Fare + Distance × PerKmRate) × TrafficMultiplier
/// ```
///
/// Phase 3 scope note: [demoDistanceKm] and [demoTraffic] stand in for a
/// real routing/traffic API. Once Google Maps (Directions + Distance
/// Matrix) is wired up in a later phase, only those two methods need to
/// change — [calculateFare] and every screen that calls it stay the same.
class FareService {
  FareService._();

  /// Produces a deterministic-but-varied DEMO distance (in km) for a given
  /// pickup/destination pair, so the same route always quotes the same
  /// distance during a demo instead of jumping around on every rebuild.
  static double demoDistanceKm({String? pickup, String? destination}) {
    final String seed = '${pickup ?? ''}->${destination ?? ''}';
    if (seed == '->') return 5.2;
    final int hash = seed.codeUnits.fold<int>(0, (sum, unit) => sum + unit);
    // Map the hash onto a realistic intra-city range of 1.5 km - 18 km.
    final double distance = 1.5 + (hash % 165) / 10;
    return double.parse(distance.toStringAsFixed(1));
  }

  /// Produces a DEMO traffic level. In the absence of a real traffic feed
  /// this is derived from the current time of day, which gives a
  /// reasonably believable rush-hour effect for a hackathon demo.
  static TrafficLevel demoTraffic({DateTime? at}) {
    final DateTime now = at ?? DateTime.now();
    final int hour = now.hour;
    final bool isRushHour =
        (hour >= 8 && hour <= 10) || (hour >= 17 && hour <= 20);
    final bool isMidday = hour >= 12 && hour <= 15;
    if (isRushHour) return TrafficLevel.high;
    if (isMidday) return TrafficLevel.medium;
    return TrafficLevel.low;
  }

  /// Applies the fare formula for a single [vehicle] given [distanceKm]
  /// and [traffic], returning the full itemised [FareBreakdown].
  static FareBreakdown calculateFare({
    required VehicleType vehicle,
    required double distanceKm,
    required TrafficLevel traffic,
  }) {
    final double baseFare = vehicle.baseFare;
    final double distanceCharge = distanceKm * vehicle.perKmRate;
    final double subtotal = baseFare + distanceCharge;
    final double total = subtotal * traffic.multiplier;
    final double trafficCharge = total - subtotal;

    return FareBreakdown(
      vehicle: vehicle,
      distanceKm: distanceKm,
      traffic: traffic,
      baseFare: baseFare,
      distanceCharge: distanceCharge,
      trafficCharge: trafficCharge,
      totalFare: total.roundToDouble(),
    );
  }

  /// Phase 4: re-applies the fare formula to an existing [FareBreakdown]
  /// when live traffic changes mid-ride (e.g. on the Live Tracking
  /// screen), keeping the same vehicle and distance but swapping in the
  /// new [traffic] level. Kept as a thin wrapper around [calculateFare]
  /// so the fare formula itself only ever lives in one place.
  static FareBreakdown recalculateForTraffic({
    required FareBreakdown previous,
    required TrafficLevel traffic,
  }) {
    return calculateFare(
      vehicle: previous.vehicle,
      distanceKm: previous.distanceKm,
      traffic: traffic,
    );
  }

  /// Convenience helper: calculates fares for every [VehicleType] at once,
  /// used by the Vehicle Selection screen so all four cards share the
  /// same distance/traffic snapshot.
  static Map<VehicleType, FareBreakdown> calculateAllFares({
    required double distanceKm,
    required TrafficLevel traffic,
  }) {
    return {
      for (final vehicle in VehicleType.values)
        vehicle: calculateFare(
          vehicle: vehicle,
          distanceKm: distanceKm,
          traffic: traffic,
        ),
    };
  }
}
