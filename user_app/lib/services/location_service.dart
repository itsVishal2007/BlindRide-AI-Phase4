import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;

import '../models/location_fix.dart';
import '../models/place.dart';

/// Provides pickup-location auto-detection and destination search results
/// for the Book Ride screen.
///
/// Phase 3 scope note: all data below is DEMO data so the booking flow
/// can be built and tested end-to-end without a Google Maps / Places API
/// key. Swap [detectPickup] and [search] for real geocoding/Places calls
/// in a later phase — every screen that consumes this service stays the
/// same because the return types don't change.
class LocationService {
  LocationService._();

  static const Place _demoPickup = Place(
    name: 'Current location',
    address: 'Avadi, Chennai, Tamil Nadu',
    icon: Icons.my_location,
  );

  static const List<Place> _recent = [
    Place(name: 'Chennai Central', address: 'Park Town, Chennai'),
    Place(name: 'Koyambedu Bus Terminus', address: 'Koyambedu, Chennai'),
    Place(name: 'Anna Nagar Tower Park', address: 'Anna Nagar, Chennai'),
  ];

  static const List<Place> _favourites = [
    Place(name: 'Home', address: 'Avadi, Chennai', icon: Icons.home),
    Place(name: 'Work', address: 'Guindy, Chennai', icon: Icons.work),
  ];

  static const List<Place> _searchable = [
    ..._recent,
    ..._favourites,
    Place(name: 'Chennai Airport', address: 'Meenambakkam, Chennai'),
    Place(name: 'Marina Beach', address: 'Triplicane, Chennai'),
    Place(name: 'T. Nagar', address: 'Thyagaraya Nagar, Chennai'),
    Place(name: 'Chennai Egmore Railway Station', address: 'Egmore, Chennai'),
    Place(name: 'Vellore', address: 'Vellore, Tamil Nadu'),
  ];

  /// Simulates GPS + reverse-geocoding to auto-detect the rider's pickup
  /// location. Resolves after a short delay so the loading state on the
  /// Book Ride screen has something real to show.
  static Future<Place> detectPickup() async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    return _demoPickup;
  }

  static List<Place> recentLocations() => List.unmodifiable(_recent);

  static List<Place> favouriteLocations() => List.unmodifiable(_favourites);

  /// Filters the demo place catalogue by [query] (case-insensitive,
  /// matches name or address). Used by both manual typing and voice
  /// search results on the Book Ride screen.
  static List<Place> search(String query) {
    final String needle = query.trim().toLowerCase();
    if (needle.isEmpty) return const [];
    return _searchable
        .where(
          (place) =>
              place.name.toLowerCase().contains(needle) ||
              place.address.toLowerCase().contains(needle),
        )
        .toList();
  }

  /// Fallback point used whenever real GPS can't be read (permission
  /// denied, location services off, or a timeout) — the same Chennai
  /// point [_demoPickup] represents, so the map still shows something
  /// sensible instead of an empty screen or a crash.
  static const LatLng _fallbackLatLng = LatLng(13.0827, 80.2707);

  /// Phase 4: reads the rider's real device location via `geolocator`,
  /// handling every failure mode called out in the spec — permission
  /// denied, permanently denied, location services disabled, and
  /// timeouts — by returning a [LocationFix] with a usable fallback
  /// point rather than throwing or spinning forever.
  ///
  /// This never throws: every branch below returns a [LocationFix].
  static Future<LocationFix> getLiveLocation({
    Duration timeout = const Duration(seconds: 10),
  }) async {
    try {
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const LocationFix(
          position: _fallbackLatLng,
          isLive: false,
          error: LocationErrorType.serviceDisabled,
        );
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        return const LocationFix(
          position: _fallbackLatLng,
          isLive: false,
          error: LocationErrorType.permissionDeniedForever,
        );
      }
      if (permission == LocationPermission.denied) {
        return const LocationFix(
          position: _fallbackLatLng,
          isLive: false,
          error: LocationErrorType.permissionDenied,
        );
      }

      final Position position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: timeout,
        ),
      );
      return LocationFix(
        position: LatLng(position.latitude, position.longitude),
        isLive: true,
      );
    } on TimeoutException catch (_) {
      return const LocationFix(
        position: _fallbackLatLng,
        isLive: false,
        error: LocationErrorType.timeout,
      );
    } on Object catch (_) {
      // Any other platform-specific failure (e.g. unsupported on web
      // without HTTPS, plugin not registered, etc.) — never crash the
      // booking/tracking flow because of a location error.
      return const LocationFix(
        position: _fallbackLatLng,
        isLive: false,
        error: LocationErrorType.unknown,
      );
    }
  }
}
