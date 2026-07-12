import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

/// A tiny app-wide locale controller shared by user_app and driver_app so
/// the language switcher on the profile screen can change the active
/// locale without any external state-management package.
///
/// Usage:
/// ```dart
/// ValueListenableBuilder<Locale>(
///   valueListenable: LocaleController.instance.locale,
///   builder: (context, locale, _) => MaterialApp(locale: locale, ...),
/// );
/// ```
class LocaleController {
  LocaleController._internal() : locale = ValueNotifier(_defaultLocale);

  static final LocaleController instance = LocaleController._internal();

  static const Locale _defaultLocale = Locale(AppConstants.localeEnglish);

  final ValueNotifier<Locale> locale;

  void setLocale(Locale newLocale) {
    locale.value = newLocale;
  }

  void toggleEnglishTamil() {
    locale.value = locale.value.languageCode == AppConstants.localeEnglish
        ? const Locale(AppConstants.localeTamil)
        : const Locale(AppConstants.localeEnglish);
  }
}
