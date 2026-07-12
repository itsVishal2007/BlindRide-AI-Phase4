import 'package:flutter/material.dart';

/// A pickup, destination, recent, or favourite location shown on the
/// Book Ride screen.
class Place {
  const Place({
    required this.name,
    required this.address,
    this.icon = Icons.location_on_outlined,
  });

  /// Short label, e.g. "Home", "Office", "Chennai Central".
  final String name;

  /// Full address line shown under the name.
  final String address;

  final IconData icon;

  String get displayLine =>
      name == address ? address : '$name, $address';
}
