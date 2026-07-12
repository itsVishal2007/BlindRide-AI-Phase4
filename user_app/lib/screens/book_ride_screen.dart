import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../l10n/generated/app_localizations.dart';
import '../models/place.dart';
import '../models/ride_booking.dart';
import '../routes/app_router.dart';
import '../services/location_service.dart';
import '../services/tts_service.dart';
import '../widgets/place_tile.dart';

/// Phase 3 "Book a ride" screen: pickup is auto-detected, and the rider
/// can set a destination by voice, by typing, or by picking a recent or
/// favourite location. Confirming moves to the Vehicle Selection screen
/// with the pickup/destination captured in a [RideBooking] draft.
class BookRideScreen extends StatefulWidget {
  const BookRideScreen({super.key});

  @override
  State<BookRideScreen> createState() => _BookRideScreenState();
}

class _BookRideScreenState extends State<BookRideScreen> {
  final _destinationController = TextEditingController();
  final stt.SpeechToText _speech = stt.SpeechToText();

  Place? _pickup;
  bool _detectingPickup = true;
  bool _isListening = false;
  List<Place> _searchResults = const [];

  @override
  void initState() {
    super.initState();
    _speech.initialize();
    _detectPickup();
    _destinationController.addListener(_onDestinationChanged);
  }

  Future<void> _detectPickup() async {
    final l10n = AppLocalizations.of(context)!;
    await TtsService.instance.speak(
      l10n.bookRideDetectingPickupSpoken,
      languageCode: Localizations.localeOf(context).languageCode,
    );
    final Place place = await LocationService.detectPickup();
    if (!mounted) return;
    setState(() {
      _pickup = place;
      _detectingPickup = false;
    });
    await TtsService.instance.speak(
      l10n.bookRideSubtitle,
      languageCode: Localizations.localeOf(context).languageCode,
    );
  }

  void _onDestinationChanged() {
    setState(() {
      _searchResults = LocationService.search(_destinationController.text);
    });
  }

  Future<void> _toggleListening() async {
    if (_isListening) {
      await _speech.stop();
      setState(() => _isListening = false);
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final String languageCode = Localizations.localeOf(context).languageCode;
    final bool available = await _speech.initialize();
    if (!available) {
      await TtsService.instance.speak(
        l10n.authMicUnavailable,
        languageCode: languageCode,
      );
      return;
    }
    setState(() => _isListening = true);
    await TtsService.instance.speak(
      l10n.authMicListening,
      languageCode: languageCode,
    );
    await _speech.listen(
      localeId: languageCode == 'ta' ? 'ta_IN' : 'en_IN',
      onResult: (result) {
        _destinationController.text = result.recognizedWords;
        if (result.finalResult) {
          setState(() => _isListening = false);
        }
      },
    );
  }

  void _selectDestination(Place place) {
    setState(() {
      _destinationController.text = place.name;
      _searchResults = const [];
    });
    _goToVehicleSelection(place);
  }

  Future<void> _confirmTypedDestination() async {
    final l10n = AppLocalizations.of(context)!;
    final String text = _destinationController.text.trim();
    if (text.isEmpty) {
      await TtsService.instance.speak(
        l10n.bookRideDestinationLabel,
        languageCode: Localizations.localeOf(context).languageCode,
      );
      return;
    }
    _goToVehicleSelection(Place(name: text, address: text));
  }

  Future<void> _goToVehicleSelection(Place destination) async {
    if (_pickup == null) return;
    final l10n = AppLocalizations.of(context)!;
    await TtsService.instance.speak(
      l10n.bookRideDestinationSetSpoken(destination.name),
      languageCode: Localizations.localeOf(context).languageCode,
    );
    if (!mounted) return;
    context.push(
      AppRoutes.vehicleSelection,
      extra: RideBooking(pickup: _pickup!, destination: destination),
    );
  }

  @override
  void dispose() {
    TtsService.instance.stop();
    _speech.stop();
    _destinationController.removeListener(_onDestinationChanged);
    _destinationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final String languageCode = Localizations.localeOf(context).languageCode;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.bookRideTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppDimens.space16),
          children: [
            // Pickup (auto-detected)
            Semantics(
              label: _detectingPickup
                  ? l10n.bookRideDetectingPickupSpoken
                  : '${l10n.bookRidePickupLabel}: ${_pickup?.address}',
              child: SectionCard(
                title: l10n.bookRidePickupLabel,
                child: _detectingPickup
                    ? Row(
                        children: [
                          const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2.4),
                          ),
                          const SizedBox(width: AppDimens.space12),
                          Text(l10n.bookRideDetectingPickupSpoken),
                        ],
                      )
                    : Row(
                        children: [
                          const Icon(Icons.my_location,
                              color: AppColors.primary),
                          const SizedBox(width: AppDimens.space12),
                          Expanded(
                            child: Text(
                              _pickup?.address ?? '',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: AppDimens.space20),
            Text(
              l10n.bookRideSubtitle,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: AppDimens.space16),
            AppTextField(
              label: l10n.bookRideDestinationLabel,
              controller: _destinationController,
              prefixIcon: Icons.flag_outlined,
              suffixIcon: Semantics(
                button: true,
                label: _isListening ? l10n.authMicListening : l10n.authMicIdle,
                child: IconButton(
                  icon: Icon(_isListening ? Icons.mic : Icons.mic_none),
                  onPressed: _toggleListening,
                ),
              ),
              hintText: l10n.bookRideDestinationHint,
            ),
            const SizedBox(height: AppDimens.space16),
            PrimaryButton(
              label: l10n.bookRideFindRides,
              icon: Icons.search,
              onPressed: _confirmTypedDestination,
            ),
            if (_searchResults.isNotEmpty) ...[
              const SizedBox(height: AppDimens.space24),
              Text(
                l10n.bookRideSearchResultsSection,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              SectionCard(
                child: Column(
                  children: [
                    for (final place in _searchResults)
                      PlaceTile(
                        place: place,
                        onTap: () => _selectDestination(place),
                      ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: AppDimens.space24),
            Text(
              l10n.bookRideFavouritesSection,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppDimens.space8),
            SectionCard(
              child: Column(
                children: [
                  for (final place in LocationService.favouriteLocations())
                    PlaceTile(
                      place: place,
                      onTap: () => _selectDestination(place),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppDimens.space24),
            Text(
              l10n.bookRideRecentSection,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppDimens.space8),
            SectionCard(
              child: Column(
                children: [
                  for (final place in LocationService.recentLocations())
                    PlaceTile(
                      place: place,
                      onTap: () => _selectDestination(place),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppDimens.space32),
            Semantics(
              button: true,
              label: l10n.commonReplayInstructions,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.volume_up),
                label: Text(l10n.commonReplayInstructions),
                onPressed: () => TtsService.instance.speak(
                  l10n.bookRideSubtitle,
                  languageCode: languageCode,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
