import 'driver.dart';
import 'place.dart';

/// A point-in-time snapshot of a ride, shown on the Family Tracking
/// screen and (conceptually) sharable with a trusted contact.
///
/// Phase 4 scope note: [FamilyTrackingService.demoSnapshot] builds this
/// from in-memory demo data. A later phase can populate it from a
/// Firestore `rides/{id}` document stream instead — the screen that
/// renders this class does not need to change.
class FamilyTrackingSnapshot {
  const FamilyTrackingSnapshot({
    required this.riderLocationLabel,
    required this.pickup,
    required this.destination,
    required this.rideStatusLabel,
    required this.lastUpdated,
    this.driver,
  });

  final String riderLocationLabel;
  final Place pickup;
  final Place destination;
  final String rideStatusLabel;
  final DateTime lastUpdated;
  final Driver? driver;

  String get formattedLastUpdated =>
      '${lastUpdated.hour.toString().padLeft(2, '0')}:${lastUpdated.minute.toString().padLeft(2, '0')}:${lastUpdated.second.toString().padLeft(2, '0')}';
}
