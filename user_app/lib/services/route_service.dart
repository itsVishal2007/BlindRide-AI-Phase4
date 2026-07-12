import 'dart:math' as math;

import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;

import '../models/place.dart';
import '../models/place_location_x.dart';
import '../models/route_result.dart';
import '../models/traffic_level.dart';
import 'fare_service.dart';

/// Computes the route (distance, duration, traffic, polyline) between a
/// pickup and destination [Place].
///
/// Phase 4 scope note: [demoRoute] reuses [FareService]'s existing DEMO
/// distance/traffic helpers so every screen keeps quoting a single,
/// consistent distance for a given pickup/destination pair, and adds a
/// duration + a straight-line polyline on top. The architecture is built
/// so only the body of this class needs to change to call the real
/// Google Directions API, Distance Matrix API, or Routes API — every
/// caller (fare cards, the map widget, the live-tracking screen) keeps
/// using the same [RouteResult] shape.
class RouteService {
  RouteService._();

  /// Average demo travel speed (km/h) per traffic level, used only to
  /// derive a plausible ETA in demo mode.
  static double _averageSpeedKmh(TrafficLevel traffic) {
    switch (traffic) {
      case TrafficLevel.low:
        return 32;
      case TrafficLevel.medium:
        return 22;
      case TrafficLevel.high:
        return 14;
    }
  }

  /// Builds a demo [RouteResult] for [pickup] -> [destination].
  ///
  /// [trafficOverride] lets callers (e.g. a periodic "live traffic"
  /// timer on the tracking screen) force a specific traffic level
  /// instead of the time-of-day default from [FareService.demoTraffic].
  static RouteResult demoRoute({
    required Place pickup,
    required Place destination,
    TrafficLevel? trafficOverride,
  }) {
    final double distanceKm = FareService.demoDistanceKm(
      pickup: pickup.name,
      destination: destination.name,
    );
    final TrafficLevel traffic = trafficOverride ?? FareService.demoTraffic();
    final double hours = distanceKm / _averageSpeedKmh(traffic);
    final int durationMinutes = (hours * 60).round().clamp(1, 999);

    return RouteResult(
      distanceKm: distanceKm,
      durationMinutes: durationMinutes,
      traffic: traffic,
      polyline: _straightLinePolyline(pickup.demoLatLng, destination.demoLatLng),
    );
  }

  /// Generates a simple multi-point line between [start] and [end] so
  /// the demo map has something more organic-looking than a single
  /// straight segment. Real routing (road-following polylines) is left
  /// for the Google Directions/Routes API integration described above.
  static List<LatLng> _straightLinePolyline(
    LatLng start,
    LatLng end, {
    int segments = 8,
  }) {
    final List<LatLng> points = [];
    for (int i = 0; i <= segments; i++) {
      final double t = i / segments;
      // Small sinusoidal wobble perpendicular to the direct line so the
      // demo polyline doesn't look perfectly straight/artificial.
      final double wobble = 0.0025 * math.sin(t * math.pi);
      final double lat = start.latitude + (end.latitude - start.latitude) * t;
      final double lng =
          start.longitude + (end.longitude - start.longitude) * t + wobble;
      points.add(LatLng(lat, lng));
    }
    return points;
  }
}
