import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/driver_assigned_args.dart';
import '../models/emergency_contact.dart';
import '../models/location_fix.dart';
import '../routes/app_router.dart';
import '../services/location_service.dart';
import '../services/sos_service.dart';
import '../services/tts_service.dart';

/// Emergency SOS screen reached from the Home Screen's SOS card, or (in
/// Phase 4) from the Live Tracking screen while a ride is active. Shows
/// a single, very large red button that a visually impaired rider can
/// find by touch alone.
///
/// Phase 4 additions on top of the Phase 2/3 flow: a confirmation step
/// before the alert actually sends (so an accidental tap can't trigger
/// it), a demo emergency-contact list with real `tel:` calling, and
/// buttons to share the rider's location and ride details. Real dispatch
/// to emergency contacts / support staff still lands with the backend in
/// a later phase — this screen simulates it and says so out loud,
/// matching the Flask prototype's SOS flow.
class EmergencySosScreen extends StatefulWidget {
  const EmergencySosScreen({super.key, this.args});

  /// The active ride, if the screen was opened while one is in progress.
  /// Null when opened from Home with no active ride — "Share ride
  /// details" is hidden/disabled in that case.
  final DriverAssignedArgs? args;

  @override
  State<EmergencySosScreen> createState() => _EmergencySosScreenState();
}

class _EmergencySosScreenState extends State<EmergencySosScreen> {
  bool _isSending = false;
  bool _sent = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _announce());
  }

  Future<void> _announce() async {
    final l10n = AppLocalizations.of(context)!;
    await TtsService.instance.speak(
      l10n.sosSubtitle,
      languageCode: Localizations.localeOf(context).languageCode,
    );
  }

  Future<void> _onSosTap() async {
    final l10n = AppLocalizations.of(context)!;
    // Confirmation step so a single accidental touch never sends a real
    // alert — the rider must explicitly confirm on a second, separate
    // control.
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.sosConfirmTitle),
        content: Text(l10n.sosConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.sosCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.sosConfirmYes),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await _triggerSos();
  }

  Future<void> _triggerSos() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isSending = true);
    await TtsService.instance.speak(
      l10n.sosConfirmSpoken,
      languageCode: Localizations.localeOf(context).languageCode,
    );
    await Future<void>.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() {
      _isSending = false;
      _sent = true;
    });
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.sosSentSnackbar)));
  }

  Future<void> _callContact(EmergencyContact contact) async {
    final bool launched = await SosService.callContact(contact);
    if (!mounted) return;
    if (!launched) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.sosDemoNotice)));
    }
  }

  Future<void> _shareLocation() async {
    final l10n = AppLocalizations.of(context)!;
    final LocationFix fix = await LocationService.getLiveLocation();
    final String message = SosService.buildLocationMessage(fix.position);
    await Clipboard.setData(ClipboardData(text: message));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.sosLocationCopied)));
  }

  Future<void> _shareRideDetails() async {
    final l10n = AppLocalizations.of(context)!;
    final DriverAssignedArgs? args = widget.args;
    if (args == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.sosNoActiveRide)));
      return;
    }
    final String message = SosService.buildRideDetailsMessage(
      pickup: args.booking.pickup,
      destination: args.booking.destination,
      driver: args.driver,
    );
    await Clipboard.setData(ClipboardData(text: message));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.sosRideDetailsCopied)));
  }

  void _openFamilyTracking() {
    context.push(AppRoutes.familyTracking, extra: widget.args);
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
      appBar: AppBar(title: Text(l10n.sosTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppDimens.space24),
          children: [
            Text(
              l10n.sosSubtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: AppDimens.space32),
            Center(
              child: Semantics(
                button: true,
                label: l10n.sosButtonLabel,
                child: GestureDetector(
                  onTap: _isSending || _sent ? null : _onSosTap,
                  child: Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _sent ? AppColors.success : AppColors.error,
                    ),
                    child: Center(
                      child: _isSending
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Icon(
                              _sent ? Icons.check : Icons.emergency_share,
                              size: 72,
                              color: Colors.white,
                            ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppDimens.space24),
            Text(
              _sent ? l10n.sosSentSnackbar : l10n.sosButtonLabel,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppDimens.space8),
            Text(
              l10n.sosDemoNotice,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: AppDimens.space32),
            SectionCard(
              title: l10n.sosContactsSection,
              child: Column(
                children: [
                  for (final contact in SosService.demoContacts())
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppDimens.space4,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  contact.name,
                                  style: Theme.of(context).textTheme.titleSmall,
                                ),
                                Text(
                                  contact.relation,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(color: AppColors.textSecondary),
                                ),
                              ],
                            ),
                          ),
                          OutlinedButton.icon(
                            icon: const Icon(Icons.call),
                            label: Text(l10n.sosCallContact),
                            onPressed: () => _callContact(contact),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppDimens.space16),
            OutlinedButton.icon(
              icon: const Icon(Icons.share_location),
              label: Text(l10n.sosShareLocation),
              onPressed: _shareLocation,
            ),
            const SizedBox(height: AppDimens.space12),
            OutlinedButton.icon(
              icon: const Icon(Icons.assignment_outlined),
              label: Text(l10n.sosShareRideDetails),
              onPressed: _shareRideDetails,
            ),
            const SizedBox(height: AppDimens.space12),
            OutlinedButton.icon(
              icon: const Icon(Icons.people_outline),
              label: Text(l10n.sosOpenFamilyTracking),
              onPressed: _openFamilyTracking,
            ),
            const SizedBox(height: AppDimens.space32),
            Center(
              child: OutlinedButton(
                onPressed: () => context.pop(),
                child: Text(l10n.sosCancel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
