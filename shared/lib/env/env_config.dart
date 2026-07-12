/// Environment configuration for BlindRide AI.
///
/// Values are supplied at build/run time via `--dart-define` (or a
/// `--dart-define-from-file` JSON file) so that the same source tree can
/// be compiled for `dev`, `staging`, and `prod` without editing code or
/// checking in secrets. See RUN_COMMANDS.md at the repository root for
/// exact commands.
class EnvConfig {
  EnvConfig._();

  /// One of: dev, staging, prod. Defaults to dev for local development.
  static const String environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: 'dev',
  );

  static bool get isDev => environment == 'dev';
  static bool get isStaging => environment == 'staging';
  static bool get isProd => environment == 'prod';

  /// Base URL for any custom backend / Cloud Functions HTTPS endpoints
  /// used in later phases (ride matching, pricing, notifications).
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.dev.blindride.ai',
  );

  /// Google Maps API key, injected per-platform at build time.
  static const String mapsApiKey = String.fromEnvironment(
    'MAPS_API_KEY',
    defaultValue: '',
  );

  // ---- Firebase project configuration ----
  // These are read from --dart-define so each of the three apps can point
  // at the same Firebase project without hard-coding secrets in source.
  static const String firebaseApiKey = String.fromEnvironment(
    'FIREBASE_API_KEY',
    defaultValue: '',
  );
  static const String firebaseAppId = String.fromEnvironment(
    'FIREBASE_APP_ID',
    defaultValue: '',
  );
  static const String firebaseMessagingSenderId = String.fromEnvironment(
    'FIREBASE_MESSAGING_SENDER_ID',
    defaultValue: '',
  );
  static const String firebaseProjectId = String.fromEnvironment(
    'FIREBASE_PROJECT_ID',
    defaultValue: 'blindride-ai-dev',
  );
  static const String firebaseStorageBucket = String.fromEnvironment(
    'FIREBASE_STORAGE_BUCKET',
    defaultValue: '',
  );
  static const String firebaseAuthDomain = String.fromEnvironment(
    'FIREBASE_AUTH_DOMAIN',
    defaultValue: '',
  );
  static const String firebaseIosBundleId = String.fromEnvironment(
    'FIREBASE_IOS_BUNDLE_ID',
    defaultValue: '',
  );

  /// Whether Firebase has been configured with real credentials for the
  /// current build. Screens use this to show a clear setup message
  /// instead of a confusing Firebase exception during early development.
  static bool get isFirebaseConfigured =>
      firebaseApiKey.isNotEmpty && firebaseAppId.isNotEmpty;
}
