import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../models/fare_breakdown.dart';
import '../models/traffic_level.dart';

/// Displays "Distance / Traffic / Base Fare / Distance Charge / Traffic
/// Charge / Final Estimated Fare" as itemised rows, used on the Confirm
/// Ride screen.
class FareBreakdownList extends StatelessWidget {
  const FareBreakdownList({super.key, required this.fare});

  final FareBreakdown fare;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _row(context, 'Distance', fare.formattedDistance),
        _row(context, 'Traffic', fare.traffic.label),
        const Divider(height: AppDimens.space24),
        _row(context, 'Base Fare', fare.formattedBase),
        _row(context, 'Distance Charge', fare.formattedDistanceCharge),
        _row(context, 'Traffic Charge', fare.formattedTrafficCharge),
        const Divider(height: AppDimens.space24),
        _row(
          context,
          'Final Estimated Fare',
          fare.formattedTotal,
          emphasize: true,
        ),
      ],
    );
  }

  Widget _row(BuildContext context, String label, String value,
      {bool emphasize = false}) {
    final style = emphasize
        ? Theme.of(context)
            .textTheme
            .titleLarge
            ?.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary)
        : Theme.of(context).textTheme.bodyLarge;

    return Semantics(
      label: '$label $value',
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppDimens.space8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: style),
            Text(value, style: style),
          ],
        ),
      ),
    );
  }
}
