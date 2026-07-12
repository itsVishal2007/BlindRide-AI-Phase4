import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;

import 'traffic_level.dart';

/// Result of a (demo or real) route calculation produced by
/// `RouteService.demoRoute`. Bundles the distance/duration/traffic used
/// for fare calculation together with a polyline so a single call can
/// feed both the fare card and the map widget.
///
/// Phase 4 scope note: [polyline] is generated locally in demo mode. The
/// architecture allows swapping the body of `RouteService.demoRoute` for
/// a real Google Directions/Routes API call later — this class's shape
/// does not need to change.
class RouteResult {
  const RouteResult({
    required this.distanceKm,
    required this.durationMinutes,
    required this.traffic,
    required this.polyline,
  });

  final double distanceKm;
  final int durationMinutes;
  final TrafficLevel traffic;

  /// Ordered points describing the route from pickup to destination.
  final List<LatLng> polyline;

  String get formattedDistance => '${distanceKm.toStringAsFixed(1)} km';
  String get formattedDuration => '$durationMinutes min';
}
