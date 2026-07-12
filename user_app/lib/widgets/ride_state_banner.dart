import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../models/ride_state.dart';

/// A single banner showing the current [RideState] with its icon and a
/// localised label, wrapped as a live region so screen readers announce
/// it automatically whenever the ride state changes.
class RideStateBanner extends StatelessWidget {
  const RideStateBanner({super.key, required this.state, required this.label});

  final RideState state;
  final String label;

  Color _colorFor(RideState state) {
    switch (state) {
      case RideState.rideCompleted:
        return AppColors.success;
      case RideState.rideCancelled:
        return AppColors.error;
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color color = _colorFor(state);
    return Semantics(
      liveRegion: true,
      label: label,
      child: SectionCard(
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: 0.12),
              ),
              child: Icon(state.icon, color: color),
            ),
            const SizedBox(width: AppDimens.space16),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
