import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../services/app_settings_controller.dart';
import '../services/tts_service.dart';

/// Accessibility settings screen reached from the Home Screen's Settings
/// card: language switcher, high-contrast display toggle, and a button
/// to replay the full spoken app instructions.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _speakFullInstructions(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    await TtsService.instance.speak(
      l10n.settingsReplayFullSpoken,
      languageCode: Localizations.localeOf(context).languageCode,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppDimens.space16),
        children: [
          SectionCard(
            title: l10n.settingsLanguageSection,
            child: Column(
              children: [
                _LanguageTile(label: 'English', locale: const Locale('en')),
                const Divider(height: 1),
                _LanguageTile(
                  label: 'தமிழ் (Tamil)',
                  locale: const Locale('ta'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimens.space16),
          SectionCard(
            title: l10n.settingsHighContrast,
            child: ValueListenableBuilder<bool>(
              valueListenable: AppSettingsController.instance.highContrast,
              builder: (context, highContrast, _) {
                return SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: highContrast,
                  title: Text(l10n.settingsHighContrast),
                  onChanged: (value) =>
                      AppSettingsController.instance.setHighContrast(value),
                );
              },
            ),
          ),
          const SizedBox(height: AppDimens.space16),
          SectionCard(
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.volume_up, color: AppColors.primary),
              title: Text(l10n.settingsReplayInstructions),
              onTap: () => _speakFullInstructions(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({required this.label, required this.locale});

  final String label;
  final Locale locale;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label),
      trailing: Localizations.localeOf(context) == locale
          ? const Icon(Icons.check_circle, color: AppColors.primary)
          : null,
      onTap: () => LocaleController.instance.setLocale(locale),
    );
  }
}
