import 'package:blindride_shared/blindride_shared.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Initialises Firebase for driver_app. Mirrors user_app's FirebaseInit
/// so both apps share identical start-up behaviour against the same
/// Firebase project.
class FirebaseInit {
  FirebaseInit._();

  static bool _initialized = false;

  static Future<void> ensureInitialized() async {
    if (_initialized) return;

    if (!EnvConfig.isFirebaseConfigured) {
      debugPrint(
        'BlindRide driver_app: Firebase not configured. '
        'Pass --dart-define=FIREBASE_API_KEY=... and related keys to enable it.',
      );
      return;
    }

    await FirebaseService.initialize();
    _initialized = true;
  }
}
