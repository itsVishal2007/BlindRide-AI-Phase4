import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// App-wide, persisted accessibility settings for user_app: currently just
/// the high-contrast theme toggle. Mirrors the simple `ValueNotifier`
/// pattern used by `LocaleController` in the shared package so `app.dart`
/// can listen to both with the same `ValueListenableBuilder` approach.
class AppSettingsController {
  AppSettingsController._internal() : highContrast = ValueNotifier(false);

  static final AppSettingsController instance =
      AppSettingsController._internal();

  final ValueNotifier<bool> highContrast;

  /// Loads the persisted high-contrast preference. Called once from
  /// `main.dart` before `runApp`.
  Future<void> load() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    highContrast.value =
        prefs.getBool(AppConstants.prefKeyHighContrast) ?? false;
  }

  Future<void> setHighContrast(bool value) async {
    highContrast.value = value;
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.prefKeyHighContrast, value);
  }
}
