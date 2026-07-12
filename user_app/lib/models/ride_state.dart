import 'package:flutter/material.dart';

/// The full ride lifecycle shown on the Phase 4 Live Tracking screen.
///
/// Screens map each value to a localised label/spoken announcement via
/// `AppLocalizations` (see `RideStateL10n` usage in
/// `live_tracking_screen.dart`) — this enum only owns ordering and the
/// icon shown in the ride-state banner.
enum RideState {
  driverSearching,
  driverAssigned,
  driverArriving,
  driverArrived,
  rideStarted,
  rideInProgress,
  nearDestination,
  rideCompleted,
  rideCancelled,
}

extension RideStateData on RideState {
  IconData get icon {
    switch (this) {
      case RideState.driverSearching:
        return Icons.search;
      case RideState.driverAssigned:
        return Icons.person_pin_circle_outlined;
      case RideState.driverArriving:
        return Icons.directions_car;
      case RideState.driverArrived:
        return Icons.pin_drop;
      case RideState.rideStarted:
        return Icons.play_circle_outline;
      case RideState.rideInProgress:
        return Icons.alt_route;
      case RideState.nearDestination:
        return Icons.near_me;
      case RideState.rideCompleted:
        return Icons.flag_circle;
      case RideState.rideCancelled:
        return Icons.cancel_outlined;
    }
  }

  /// Whether the ride has finished (successfully or not) and tracking /
  /// timers should stop.
  bool get isTerminal =>
      this == RideState.rideCompleted || this == RideState.rideCancelled;
}
