import 'package:blindride_shared/blindride_shared.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Initialises Firebase for admin_panel (Flutter Web). Mirrors the
/// mobile apps' FirebaseInit so all three products share one Firebase
/// project and initialisation pattern.
class FirebaseInit {
  FirebaseInit._();

  static bool _initialized = false;

  static Future<void> ensureInitialized() async {
    if (_initialized) return;

    if (!EnvConfig.isFirebaseConfigured) {
      debugPrint(
        'BlindRide admin_panel: Firebase not configured. '
        'Pass --dart-define=FIREBASE_API_KEY=... and related keys to enable it.',
      );
      return;
    }

    await FirebaseService.initialize();
    _initialized = true;
  }
}
