import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/generated/app_localizations.dart';
import 'routes/app_router.dart';
import 'services/app_settings_controller.dart';

/// Root widget for user_app. Wires up the shared Material 3 theme,
/// English/Tamil localisation, the optional high-contrast accessibility
/// theme, and the go_router configuration.
class UserApp extends StatelessWidget {
  const UserApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: LocaleController.instance.locale,
      builder: (context, locale, _) {
        return ValueListenableBuilder<bool>(
          valueListenable: AppSettingsController.instance.highContrast,
          builder: (context, highContrast, _) {
            return MaterialApp.router(
              title: 'BlindRide',
              debugShowCheckedModeBanner: false,
              theme: highContrast ? AppTheme.highContrast() : AppTheme.light(),
              darkTheme:
                  highContrast ? AppTheme.highContrast() : AppTheme.dark(),
              themeMode: highContrast ? ThemeMode.dark : ThemeMode.system,
              locale: locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              routerConfig: appRouter,
            );
          },
        );
      },
    );
  }
}
