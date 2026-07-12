import '../models/driver.dart';
import '../models/family_tracking_snapshot.dart';
import '../models/place.dart';

/// Backs the Family Tracking screen: builds a shareable snapshot of the
/// current ride and a demo share link.
///
/// Phase 4 scope note: [demoSnapshot] is assembled from whatever the
/// rider's current booking/driver already are — there's no separate
/// backend call. A later phase would instead write this snapshot to a
/// Firestore document (e.g. `rides/{id}/familyShare`) that a shared link
/// resolves to for someone outside the app; until then, [demoShareLink]
/// returns a placeholder URL so the "Copy share link" button has
/// something concrete to copy.
class FamilyTrackingService {
  FamilyTrackingService._();

  static FamilyTrackingSnapshot demoSnapshot({
    required Place pickup,
    required Place destination,
    required String riderLocationLabel,
    required String rideStatusLabel,
    Driver? driver,
  }) {
    return FamilyTrackingSnapshot(
      riderLocationLabel: riderLocationLabel,
      pickup: pickup,
      destination: destination,
      rideStatusLabel: rideStatusLabel,
      lastUpdated: DateTime.now(),
      driver: driver,
    );
  }

  /// A stable-looking demo share link. Not a real, resolvable URL —
  /// clearly namespaced under `/demo/` so nobody mistakes it for a live
  /// tracking link before Firebase Hosting + a real backend are wired
  /// up.
  static String demoShareLink(String rideSeed) {
    final String token = rideSeed.hashCode.toRadixString(16);
    return 'https://blindride.ai/demo/family-track/$token';
  }
}
