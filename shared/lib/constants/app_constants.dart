/// Non-localised, cross-app constants: Firestore collection names,
/// local storage keys, and shared route segment names. Actual on-screen
/// text lives in the per-app ARB localisation files, not here.
class AppConstants {
  AppConstants._();

  static const String appSuiteName = 'BlindRide AI';

  // Firestore collection names - shared schema across all three apps
  static const String collectionUsers = 'users';
  static const String collectionDrivers = 'drivers';
  static const String collectionRides = 'rides';
  static const String collectionVehicles = 'vehicles';
  static const String collectionAdmins = 'admins';
  static const String collectionSettings = 'app_settings';

  // Local storage / shared preferences keys
  static const String prefKeyLocale = 'blindride.locale';
  static const String prefKeyThemeMode = 'blindride.theme_mode';
  static const String prefKeyAuthToken = 'blindride.auth_token';
  static const String prefKeyOnboardingSeen = 'blindride.onboarding_seen';
  static const String prefKeyHighContrast = 'blindride.high_contrast';
  static const String prefKeyLanguageSelected = 'blindride.language_selected';

  // Supported locales
  static const String localeEnglish = 'en';
  static const String localeTamil = 'ta';

  // Ride status values shared between user_app, driver_app and admin_panel
  static const String rideStatusRequested = 'requested';
  static const String rideStatusAccepted = 'accepted';
  static const String rideStatusOngoing = 'ongoing';
  static const String rideStatusCompleted = 'completed';
  static const String rideStatusCancelled = 'cancelled';
}
