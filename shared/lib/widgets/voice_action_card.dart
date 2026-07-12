import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimens.dart';

/// A large, high-contrast, screen-reader-friendly card used for primary
/// actions on voice-first screens (e.g. the rider Home Screen). Wraps its
/// content in a [Semantics] node with a button role and a large minimum
/// touch target, per BlindRide AI's accessibility requirements.
class VoiceActionCard extends StatelessWidget {
  const VoiceActionCard({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.semanticHint,
    this.iconColor,
  });

  /// Icon shown at the top of the card.
  final IconData icon;

  /// Large label shown under the icon. Also used as the default
  /// announcement read by screen readers when the card receives focus.
  final String label;

  /// Called when the card is activated (tap, Enter/Space, or a11y action).
  final VoidCallback onTap;

  /// Extra spoken/announced hint appended after [label], e.g. instructions
  /// on what double-tapping the card will do.
  final String? semanticHint;

  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      hint: semanticHint,
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusLarge),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppDimens.radiusLarge),
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 120),
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.space16,
              vertical: AppDimens.space20,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDimens.radiusLarge),
              border: Border.all(color: AppColors.divider, width: 1.5),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 40,
                  color: iconColor ?? AppColors.primary,
                ),
                const SizedBox(width: AppDimens.space20),
                Expanded(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: AppDimens.iconLarge,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
