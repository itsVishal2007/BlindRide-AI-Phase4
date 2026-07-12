import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/driver_assigned_args.dart';
import '../models/vehicle_type.dart';
import '../routes/app_router.dart';
import '../services/tts_service.dart';

/// Phase 3 Driver Assigned screen. Shows the matched driver's details and
/// gives the rider Call / Chat / Cancel actions, plus a Ride Management
/// section (Edit Ride, Change Vehicle, Rebook Ride).
class DriverAssignedScreen extends StatefulWidget {
  const DriverAssignedScreen({super.key, required this.args});

  final DriverAssignedArgs args;

  @override
  State<DriverAssignedScreen> createState() => _DriverAssignedScreenState();
}

class _DriverAssignedScreenState extends State<DriverAssignedScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _announce());
  }

  Future<void> _announce() async {
    final l10n = AppLocalizations.of(context)!;
    final driver = widget.args.driver;
    await TtsService.instance.speak(
      l10n.driverAssignedSpoken(driver.name, driver.arrivalMinutes),
      languageCode: Localizations.localeOf(context).languageCode,
    );
  }

  void _showDemoNotice(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _cancelRide() async {
    final l10n = AppLocalizations.of(context)!;
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.driverAssignedCancelConfirmTitle),
        content: Text(l10n.driverAssignedCancelConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.driverAssignedCancelRide),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await TtsService.instance.speak(
      l10n.driverAssignedCancelledSpoken,
      languageCode: Localizations.localeOf(context).languageCode,
    );
    if (!mounted) return;
    context.go(AppRoutes.home);
  }

  void _editRide() {
    context.go(AppRoutes.bookRide);
  }

  void _changeVehicle() {
    context.push(AppRoutes.vehicleSelection, extra: widget.args.booking);
  }

  void _rebookRide() {
    context.push(AppRoutes.confirmRide, extra: widget.args.booking);
  }

  void _trackRide() {
    context.push(AppRoutes.liveTracking, extra: widget.args);
  }

  @override
  void dispose() {
    TtsService.instance.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final driver = widget.args.driver;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.driverAssignedTitle),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppDimens.space16),
          children: [
            SectionCard(
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                    child: const Icon(Icons.person, size: 40, color: AppColors.primary),
                  ),
                  const SizedBox(width: AppDimens.space16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          driver.name,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: AppDimens.space4),
                        Row(
                          children: [
                            const Icon(Icons.star, size: 18, color: AppColors.secondary),
                            const SizedBox(width: AppDimens.space4),
                            Text(driver.formattedRating),
                          ],
                        ),
                        const SizedBox(height: AppDimens.space4),
                        Text(
                          '${driver.vehicleType.label} • ${driver.vehicleNumber}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimens.space16),
            SectionCard(
              child: Row(
                children: [
                  const Icon(Icons.schedule, color: AppColors.primary),
                  const SizedBox(width: AppDimens.space12),
                  Expanded(
                    child: Text(
                      l10n.driverAssignedArrival(driver.arrivalMinutes),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimens.space24),
            PrimaryButton(
              label: l10n.driverAssignedTrackRide,
              icon: Icons.map_outlined,
              onPressed: _trackRide,
            ),
            const SizedBox(height: AppDimens.space12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.call),
                    label: Text(l10n.driverAssignedCall),
                    onPressed: () =>
                        _showDemoNotice(l10n.driverAssignedCallDemoNotice),
                  ),
                ),
                const SizedBox(width: AppDimens.space12),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.chat_bubble_outline),
                    label: Text(l10n.driverAssignedChat),
                    onPressed: () =>
                        _showDemoNotice(l10n.driverAssignedChatDemoNotice),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimens.space12),
            PrimaryButton(
              label: l10n.driverAssignedCancelRide,
              icon: Icons.close,
              expand: true,
              onPressed: _cancelRide,
            ),
            const SizedBox(height: AppDimens.space32),
            Text(
              l10n.driverAssignedManageSection,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppDimens.space8),
            SectionCard(
              child: Column(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.edit_location_alt_outlined,
                        color: AppColors.primary),
                    title: Text(l10n.driverAssignedEditRide),
                    onTap: _editRide,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.directions_car_outlined,
                        color: AppColors.primary),
                    title: Text(l10n.driverAssignedChangeVehicle),
                    onTap: _changeVehicle,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.replay, color: AppColors.primary),
                    title: Text(l10n.driverAssignedRebookRide),
                    onTap: _rebookRide,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
