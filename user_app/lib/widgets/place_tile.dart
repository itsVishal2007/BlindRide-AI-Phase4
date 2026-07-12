import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../models/place.dart';

/// Large, semantics-labelled list tile used for recent locations,
/// favourite locations, and destination search results on the Book Ride
/// screen.
class PlaceTile extends StatelessWidget {
  const PlaceTile({super.key, required this.place, required this.onTap});

  final Place place;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '${place.name}, ${place.address}',
      hint: 'Double tap to set as destination',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimens.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppDimens.space12,
            horizontal: AppDimens.space4,
          ),
          child: Row(
            children: [
              Icon(place.icon, color: AppColors.primary, size: AppDimens.iconLarge),
              const SizedBox(width: AppDimens.space16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      place.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Text(
                      place.address,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}
