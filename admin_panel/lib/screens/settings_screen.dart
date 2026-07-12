import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/generated/app_localizations.dart';
import '../routes/app_router.dart';

/// Settings screen: language switcher (English / Tamil) and sign out.
/// Additional app-configuration options (pricing rules, service areas)
/// are added in a later phase.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navSettings)),
      body: Padding(
        padding: const EdgeInsets.all(AppDimens.space24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionCard(
                title: 'Language / மொழி',
                child: Column(
                  children: [
                    _LanguageTile(label: 'English', locale: const Locale('en')),
                    const Divider(height: 1),
                    _LanguageTile(label: 'தமிழ் (Tamil)', locale: const Locale('ta')),
                  ],
                ),
              ),
              const SizedBox(height: AppDimens.space24),
              OutlinedButton.icon(
                onPressed: () => context.go(AppRoutes.login),
                icon: const Icon(Icons.logout),
                label: Text(l10n.commonSignOut),
              ),
            ],
          ),
        ),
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
          ? const Icon(Icons.check_circle, color: AppColors.roleAdmin)
          : null,
      onTap: () => LocaleController.instance.setLocale(locale),
    );
  }
}
