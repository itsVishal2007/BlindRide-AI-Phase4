import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../models/fare_breakdown.dart';
import '../models/vehicle_type.dart';

/// Large, high-contrast, screen-reader-friendly card for a single vehicle
/// choice on the Vehicle Selection screen. Shows the vehicle icon,
/// estimated fare, estimated arrival time, passenger capacity, and an
/// accessibility description, and highlights itself when [selected].
class VehicleCard extends StatelessWidget {
  const VehicleCard({
    super.key,
    required this.vehicle,
    required this.fare,
    required this.selected,
    required this.onTap,
  });

  final VehicleType vehicle;
  final FareBreakdown fare;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String semanticLabel =
        '${vehicle.label}. Estimated fare ${fare.formattedTotal}. '
        'Arrives in ${vehicle.demoEtaMinutes} minutes. '
        'Seats ${vehicle.passengerCapacity}. '
        '${vehicle.accessibilityDescription}';

    return Semantics(
      button: true,
      selected: selected,
      label: semanticLabel,
      hint: 'Double tap to select this vehicle',
      child: Material(
        color: selected
            ? AppColors.primary.withValues(alpha: 0.08)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusLarge),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppDimens.radiusLarge),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(AppDimens.space16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDimens.radiusLarge),
              border: Border.all(
                color: selected ? AppColors.primary : AppColors.divider,
                width: selected ? 2.5 : 1.5,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withValues(alpha: 0.12),
                  ),
                  child: Icon(
                    vehicle.icon,
                    size: 30,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: AppDimens.space16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              vehicle.label,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                          Text(
                            fare.formattedTotal,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppDimens.space4),
                      Row(
                        children: [
                          const Icon(Icons.schedule,
                              size: AppDimens.iconSmall,
                              color: AppColors.textSecondary),
                          const SizedBox(width: AppDimens.space4),
                          Text(
                            '${vehicle.demoEtaMinutes} min away',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(width: AppDimens.space16),
                          const Icon(Icons.person_outline,
                              size: AppDimens.iconSmall,
                              color: AppColors.textSecondary),
                          const SizedBox(width: AppDimens.space4),
                          Text(
                            '${vehicle.passengerCapacity} seats',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppDimens.space8),
                      Text(
                        vehicle.accessibilityDescription,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                      ),
                    ],
                  ),
                ),
                if (selected)
                  const Padding(
                    padding: EdgeInsets.only(left: AppDimens.space8),
                    child: Icon(Icons.check_circle,
                        color: AppColors.primary, size: AppDimens.iconLarge),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
