import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../routes/app_router.dart';
import '../services/tts_service.dart';

/// First screen the rider sees after the splash screen. Lets them choose
/// Tamil or English using very large, high-contrast buttons, and speaks
/// the welcome instruction automatically in both languages so a visually
/// impaired user never has to guess what's on screen.
class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  static const String _englishPrompt =
      'Welcome to BlindRide. Please select your language.';
  static const String _tamilPrompt =
      'வணக்கம். BlindRide செயலிக்கு வரவேற்கிறோம். உங்கள் மொழியை தேர்வு செய்யவும்.';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _announce());
  }

  Future<void> _announce() async {
    // Speak both prompts back-to-back so neither a Tamil-only nor an
    // English-only listener misses the instruction.
    await TtsService.instance.speak(_englishPrompt, languageCode: 'en');
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    await TtsService.instance.speak(_tamilPrompt, languageCode: 'ta');
  }

  Future<void> _selectLanguage(Locale locale) async {
    await TtsService.instance.stop();
    LocaleController.instance.setLocale(locale);

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.prefKeyLocale, locale.languageCode);
    await prefs.setBool(AppConstants.prefKeyLanguageSelected, true);

    if (!mounted) return;
    context.go(AppRoutes.login);
  }

  @override
  void dispose() {
    TtsService.instance.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppDimens.space24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.record_voice_over_rounded,
                  size: 64,
                  color: Colors.white,
                ),
                const SizedBox(height: AppDimens.space16),
                const Text(
                  'BlindRide',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppDimens.space8),
                const Text(
                  'உங்கள் மொழியைத் தேர்ந்தெடுக்கவும் • Choose your language',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: AppDimens.space40),
                _LanguageChoiceButton(
                  label: 'தமிழ்',
                  subLabel: 'Tamil',
                  onPressed: () => _selectLanguage(const Locale('ta')),
                ),
                const SizedBox(height: AppDimens.space20),
                _LanguageChoiceButton(
                  label: 'English',
                  subLabel: 'ஆங்கிலம்',
                  onPressed: () => _selectLanguage(const Locale('en')),
                ),
                const SizedBox(height: AppDimens.space24),
                TextButton.icon(
                  onPressed: _announce,
                  icon: const Icon(Icons.volume_up, color: Colors.white70),
                  label: const Text(
                    'Replay • மீண்டும் கேட்க',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Very large, high-contrast, tappable language button. Full-width, tall
/// touch target, and exposed to screen readers as a single button.
class _LanguageChoiceButton extends StatelessWidget {
  const _LanguageChoiceButton({
    required this.label,
    required this.subLabel,
    required this.onPressed,
  });

  final String label;
  final String subLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$label, $subLabel',
      child: SizedBox(
        width: double.infinity,
        height: 96,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: AppColors.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimens.radiusLarge),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                subLabel,
                style: const TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
