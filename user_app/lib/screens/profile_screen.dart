import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';

/// Rider profile tab. Shows a language switcher (English / Tamil) plus a
/// placeholder-free static profile summary; account editing and photo
/// upload are added in a later phase once Firebase Auth is wired up.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navProfile)),
      body: ListView(
        padding: const EdgeInsets.all(AppDimens.space16),
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundColor: AppColors.primary,
            child: Icon(Icons.person, size: 40, color: Colors.white),
          ),
          const SizedBox(height: AppDimens.space16),
          Center(
            child: Text(
              'Rider',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: AppDimens.space24),
          SectionCard(
            title: 'Language / மொழி',
            child: Column(
              children: const [
                _LanguageTile(label: 'English', locale: Locale('en')),
                Divider(height: 1),
                _LanguageTile(label: 'தமிழ் (Tamil)', locale: Locale('ta')),
              ],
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
