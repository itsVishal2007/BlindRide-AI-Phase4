import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;
import 'package:url_launcher/url_launcher.dart';

import '../models/driver.dart';
import '../models/emergency_contact.dart';
import '../models/place.dart';

/// Backs the Emergency SOS screen: the demo emergency-contact roster,
/// placing a call via the device dialer, and composing the
/// location/ride-details text that gets shared.
///
/// Phase 4 scope note: [demoContacts] is fixed DEMO data standing in for
/// contacts synced from the rider's profile in a later phase. Calling
/// and sharing use real platform APIs (`url_launcher`'s `tel:` intent)
/// wherever the platform supports it, and fail safely (returning `false`
/// instead of throwing) everywhere else — e.g. Chrome, where there's no
/// dialer to hand off to.
class SosService {
  SosService._();

  static const List<EmergencyContact> _demoContacts = [
    EmergencyContact(
      name: 'Lakshmi (Sister)',
      phoneNumber: '+919876500001',
      relation: 'Family',
    ),
    EmergencyContact(
      name: 'Ravi (Neighbour)',
      phoneNumber: '+919876500002',
      relation: 'Neighbour',
    ),
    EmergencyContact(
      name: 'BlindRide Support',
      phoneNumber: '+911800000000',
      relation: 'Support line',
    ),
  ];

  static List<EmergencyContact> demoContacts() => List.unmodifiable(_demoContacts);

  /// Places a call to [contact] using the `tel:` intent so no
  /// `CALL_PHONE` permission is ever required. Returns `true` if the
  /// dialer was launched, `false` if the platform can't place calls
  /// (e.g. Chrome/desktop) or the launch failed — callers should treat
  /// `false` as "fall back to demo mode", not as an error to surface
  /// loudly.
  static Future<bool> callContact(EmergencyContact contact) async {
    final Uri telUri = Uri(scheme: 'tel', path: contact.phoneNumber);
    try {
      if (await canLaunchUrl(telUri)) {
        return await launchUrl(telUri);
      }
      return false;
    } on Object catch (_) {
      return false;
    }
  }

  /// Builds the plain-text message shared when the rider taps
  /// "Share my location" or "Share ride details" — includes a Google
  /// Maps link built from [location] so whoever receives it can open it
  /// directly on a map.
  static String buildLocationMessage(LatLng location) {
    return 'I am sharing my live location from BlindRide: '
        'https://maps.google.com/?q=${location.latitude},${location.longitude}';
  }

  static String buildRideDetailsMessage({
    required Place pickup,
    required Place destination,
    Driver? driver,
  }) {
    final StringBuffer buffer = StringBuffer()
      ..writeln('BlindRide ride details:')
      ..writeln('Pickup: ${pickup.displayLine}')
      ..writeln('Destination: ${destination.displayLine}');
    if (driver != null) {
      buffer
        ..writeln('Driver: ${driver.name} (${driver.formattedRating}★)')
        ..writeln('Vehicle: ${driver.vehicleType.label} • ${driver.vehicleNumber}');
    }
    return buffer.toString();
  }
}
