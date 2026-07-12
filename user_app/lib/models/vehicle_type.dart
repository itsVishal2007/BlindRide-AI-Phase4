import 'package:flutter/material.dart';

/// The four ride categories riders can choose from on the Vehicle
/// Selection screen (Phase 3). Pricing constants here feed directly into
/// [FareService] — see `services/fare_service.dart`.
enum VehicleType { bike, auto, mini, sedan }

/// Static catalogue data for each [VehicleType]: display label, icon,
/// pricing inputs, passenger capacity, and the accessibility description
/// read aloud / shown on its [VehicleCard].
extension VehicleTypeData on VehicleType {
  String get label {
    switch (this) {
      case VehicleType.bike:
        return 'Bike';
      case VehicleType.auto:
        return 'Auto';
      case VehicleType.mini:
        return 'Mini';
      case VehicleType.sedan:
        return 'Sedan';
    }
  }

  IconData get icon {
    switch (this) {
      case VehicleType.bike:
        return Icons.two_wheeler;
      case VehicleType.auto:
        return Icons.electric_rickshaw;
      case VehicleType.mini:
        return Icons.directions_car;
      case VehicleType.sedan:
        return Icons.directions_car_filled;
    }
  }

  /// Base fare in rupees (₹), before distance and traffic are applied.
  double get baseFare {
    switch (this) {
      case VehicleType.bike:
        return 25;
      case VehicleType.auto:
        return 40;
      case VehicleType.mini:
        return 60;
      case VehicleType.sedan:
        return 80;
    }
  }

  /// Per-kilometre rate in rupees (₹/km).
  double get perKmRate {
    switch (this) {
      case VehicleType.bike:
        return 8;
      case VehicleType.auto:
        return 12;
      case VehicleType.mini:
        return 16;
      case VehicleType.sedan:
        return 20;
    }
  }

  int get passengerCapacity {
    switch (this) {
      case VehicleType.bike:
        return 1;
      case VehicleType.auto:
        return 3;
      case VehicleType.mini:
        return 4;
      case VehicleType.sedan:
        return 4;
    }
  }

  /// Approximate arrival time of the nearest driver, in minutes. Demo
  /// value only — Phase 4 will replace this with a live driver-distance
  /// calculation.
  int get demoEtaMinutes {
    switch (this) {
      case VehicleType.bike:
        return 3;
      case VehicleType.auto:
        return 5;
      case VehicleType.mini:
        return 7;
      case VehicleType.sedan:
        return 8;
    }
  }

  /// Short accessibility-focused description shown on the vehicle card
  /// and read aloud by TalkBack/VoiceOver/TTS.
  String get accessibilityDescription {
    switch (this) {
      case VehicleType.bike:
        return 'Fastest and cheapest. Not suitable if you need help carrying bags.';
      case VehicleType.auto:
        return 'Open-sided three-wheeler with driver assistance for boarding.';
      case VehicleType.mini:
        return 'Enclosed hatchback with space for a guide dog and one companion.';
      case VehicleType.sedan:
        return 'Most spacious and comfortable, with extra legroom for easy boarding.';
    }
  }
}
