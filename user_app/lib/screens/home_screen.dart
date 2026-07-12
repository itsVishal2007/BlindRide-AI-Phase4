import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/generated/app_localizations.dart';
import '../routes/app_router.dart';
import '../services/tts_service.dart';

/// Rider home screen. Phase 2 replaces the search-box layout with five
/// large, voice-guided action cards per the accessibility spec: Book
/// Ride, My Rides, Emergency SOS, Speak Instructions, and Settings. Every
/// card announces its own label through TTS the moment it's activated.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _announceHome());
  }

  Future<void> _announceHome() async {
    final l10n = AppLocalizations.of(context)!;
    await TtsService.instance.speak(
      l10n.homeWelcomeSpoken,
      languageCode: Localizations.localeOf(context).languageCode,
    );
  }

  Future<void> _speakThenNavigate(String label, String route) async {
    await TtsService.instance.speak(
      label,
      languageCode: Localizations.localeOf(context).languageCode,
    );
    if (!mounted) return;
    context.push(route);
  }

  Future<void> _speakFullInstructions() async {
    final l10n = AppLocalizations.of(context)!;
    await TtsService.instance.speak(
      l10n.settingsReplayFullSpoken,
      languageCode: Localizations.localeOf(context).languageCode,
    );
  }

  @override
  void dispose() {
    TtsService.instance.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppDimens.space16),
        children: [
          Text(
            l10n.homeGreeting('Rider'),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppDimens.space24),
          VoiceActionCard(
            icon: Icons.local_taxi,
            label: l10n.homeCardBookRide,
            semanticHint: l10n.homeCardBookRideHint,
            onTap: () =>
                _speakThenNavigate(l10n.homeCardBookRide, AppRoutes.bookRide),
          ),
          const SizedBox(height: AppDimens.space16),
          VoiceActionCard(
            icon: Icons.history,
            label: l10n.homeCardMyRides,
            semanticHint: l10n.homeCardMyRidesHint,
            onTap: () =>
                _speakThenNavigate(l10n.homeCardMyRides, AppRoutes.rides),
          ),
          const SizedBox(height: AppDimens.space16),
          VoiceActionCard(
            icon: Icons.emergency_share,
            iconColor: AppColors.error,
            label: l10n.homeCardSos,
            semanticHint: l10n.homeCardSosHint,
            onTap: () =>
                _speakThenNavigate(l10n.homeCardSos, AppRoutes.emergencySos),
          ),
          const SizedBox(height: AppDimens.space16),
          VoiceActionCard(
            icon: Icons.volume_up,
            label: l10n.homeCardSpeakInstructions,
            semanticHint: l10n.homeCardSpeakInstructionsHint,
            onTap: _speakFullInstructions,
          ),
          const SizedBox(height: AppDimens.space16),
          VoiceActionCard(
            icon: Icons.settings,
            label: l10n.homeCardSettings,
            semanticHint: l10n.homeCardSettingsHint,
            onTap: () =>
                _speakThenNavigate(l10n.homeCardSettings, AppRoutes.settings),
          ),
        ],
      ),
    );
  }
}
