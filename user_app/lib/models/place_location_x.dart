import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;

import 'place.dart';

/// Adds a deterministic DEMO latitude/longitude to any [Place] without
/// having to change the [Place] class itself (which Phase 3 screens
/// already construct in many places without coordinates).
///
/// Phase 4 scope note: real coordinates would normally come from the
/// Google Places/Geocoding API when a [Place] is first selected. Until
/// that's wired up, [demoLatLng] derives a stable point within the
/// Chennai metro area from a hash of the place's name+address, so the
/// same [Place] always maps to the same point during a demo instead of
/// jumping around on every rebuild.
extension PlaceLocation on Place {
  /// Roughly the centre of Chennai, Tamil Nadu.
  static const LatLng _chennaiCentre = LatLng(13.0827, 80.2707);

  LatLng get demoLatLng {
    final String seed = '$name|$address';
    final int hash = seed.codeUnits.fold<int>(0, (sum, unit) => sum + unit);
    // Spread points within roughly a 0.08 degree box (~9 km) around
    // central Chennai so pickup/destination markers land at visibly
    // different, but always in-bounds, positions.
    final double latOffset = ((hash % 160) - 80) / 1000.0;
    final double lngOffset = (((hash ~/ 7) % 160) - 80) / 1000.0;
    return LatLng(
      _chennaiCentre.latitude + latOffset,
      _chennaiCentre.longitude + lngOffset,
    );
  }
}
