import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;

/// Why a live GPS lookup did not return a real device position.
enum LocationErrorType {
  permissionDenied,
  permissionDeniedForever,
  serviceDisabled,
  timeout,
  unknown,
}

/// Result of `LocationService.getLiveLocation()`.
///
/// Always carries a usable [position] (falling back to a demo Chennai
/// point when GPS isn't available) so callers never have to null-check
/// before drawing a marker — but [isLive] and [error] tell the UI
/// whether that position is real or a fallback, so it can show the
/// right message instead of silently pretending GPS worked.
class LocationFix {
  const LocationFix({
    required this.position,
    required this.isLive,
    this.error,
  });

  final LatLng position;

  /// True when [position] came from the device's real GPS/network
  /// location. False when it's the demo fallback location.
  final bool isLive;

  /// Set when [isLive] is false, explaining why.
  final LocationErrorType? error;
}
