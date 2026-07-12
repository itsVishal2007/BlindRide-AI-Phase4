import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import '../env/env_config.dart';

/// Builds the [FirebaseOptions] for the current platform from values
/// supplied via `--dart-define` (see [EnvConfig]). This lets all three
/// apps (user_app, driver_app, admin_panel) share one initialisation
/// routine while still pointing at per-platform Firebase app IDs.
class FirebaseService {
  FirebaseService._();

  static FirebaseOptions currentPlatformOptions() {
    if (kIsWeb) {
      return FirebaseOptions(
        apiKey: EnvConfig.firebaseApiKey,
        appId: EnvConfig.firebaseAppId,
        messagingSenderId: EnvConfig.firebaseMessagingSenderId,
        projectId: EnvConfig.firebaseProjectId,
        authDomain: EnvConfig.firebaseAuthDomain,
        storageBucket: EnvConfig.firebaseStorageBucket,
      );
    }

    return FirebaseOptions(
      apiKey: EnvConfig.firebaseApiKey,
      appId: EnvConfig.firebaseAppId,
      messagingSenderId: EnvConfig.firebaseMessagingSenderId,
      projectId: EnvConfig.firebaseProjectId,
      storageBucket: EnvConfig.firebaseStorageBucket,
      iosBundleId:
          EnvConfig.firebaseIosBundleId.isNotEmpty
              ? EnvConfig.firebaseIosBundleId
              : null,
    );
  }

  /// Initialises the default Firebase app for whichever of the three
  /// apps calls this. Safe to call once during app start-up, before
  /// `runApp`. Each app's `firebase_init.dart` wraps this call.
  static Future<FirebaseApp> initialize() async {
    return Firebase.initializeApp(options: currentPlatformOptions());
  }
}
