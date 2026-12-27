import 'package:flutter/material.dart';

import 'package:recoveriq/core/constants/app_colors.dart';
import 'package:recoveriq/core/constants/app_spacing.dart';
import 'package:recoveriq/shared/theme/app_text_styles.dart';
import 'package:recoveriq/shared/widgets/app_button.dart';

/// Centered empty-state placeholder with icon, copy, and optional action.
class EmptyState extends StatelessWidget {
  /// Creates an empty state.
  const EmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  /// Illustration icon shown at 48 px.
  final IconData icon;

  /// Primary message.
  final String title;

  /// Supporting message.
  final String subtitle;

  /// Optional action button label; button is hidden when null.
  final String? actionLabel;

  /// Handler for the optional action button.
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: AppColors.textDisabled),
            const SizedBox(height: AppSpacing.md),
            Text(
              title,
              style: AppTextStyles.title,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              subtitle,
              style: AppTextStyles.bodySecondary,
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null) ...[
              const SizedBox(height: AppSpacing.lg),
              AppButton.primary(actionLabel!, onAction),
            ],
          ],
        ),
      ),
    );
  }
}
