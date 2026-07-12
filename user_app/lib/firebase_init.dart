import 'package:blindride_shared/blindride_shared.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Initialises Firebase for user_app. Called once from `main.dart` before
/// `runApp`. If Firebase credentials have not been supplied via
/// `--dart-define` yet, this is skipped so the app can still run locally
/// with the UI shell visible (screens fall back to
/// `EnvConfig.isFirebaseConfigured` to show a setup notice instead of
/// crashing).
class FirebaseInit {
  FirebaseInit._();

  static bool _initialized = false;

  static Future<void> ensureInitialized() async {
    if (_initialized) return;

    if (!EnvConfig.isFirebaseConfigured) {
      debugPrint(
        'BlindRide user_app: Firebase not configured. '
        'Pass --dart-define=FIREBASE_API_KEY=... and related keys to enable it.',
      );
      return;
    }

    await FirebaseService.initialize();
    _initialized = true;
  }
}
