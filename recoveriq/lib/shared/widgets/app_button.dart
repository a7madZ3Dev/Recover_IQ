import 'package:flutter/material.dart';

import 'package:recoveriq/core/constants/app_colors.dart';
import 'package:recoveriq/core/constants/app_spacing.dart';
import 'package:recoveriq/shared/theme/app_text_styles.dart';

enum _AppButtonVariant { primary, secondary }

/// Standard app button with primary (filled) and secondary (outlined) looks.
class AppButton extends StatelessWidget {
  /// Filled primary-color button.
  const AppButton.primary(
    this.label,
    this.onPressed, {
    this.icon,
    this.isLoading = false,
    super.key,
  }) : _variant = _AppButtonVariant.primary;

  /// Outlined transparent button.
  const AppButton.secondary(
    this.label,
    this.onPressed, {
    this.icon,
    this.isLoading = false,
    super.key,
  }) : _variant = _AppButtonVariant.secondary;

  /// Button label text.
  final String label;

  /// Tap handler; disabled while [isLoading] is true.
  final VoidCallback? onPressed;

  /// Optional leading icon.
  final IconData? icon;

  /// Shows a spinner instead of the label and disables taps.
  final bool isLoading;

  final _AppButtonVariant _variant;

  @override
  Widget build(BuildContext context) {
    final isPrimary = _variant == _AppButtonVariant.primary;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
    );

    final child = isLoading
        ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.textPrimary,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20),
                const SizedBox(width: AppSpacing.sm),
              ],
              Text(label),
            ],
          );

    final effectiveOnPressed = isLoading ? null : onPressed;

    if (isPrimary) {
      return ElevatedButton(
        onPressed: effectiveOnPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textPrimary,
          minimumSize: const Size.fromHeight(52),
          textStyle: AppTextStyles.button,
          shape: shape,
        ),
        child: child,
      );
    }

    return OutlinedButton(
      onPressed: effectiveOnPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.textPrimary,
        backgroundColor: Colors.transparent,
        minimumSize: const Size.fromHeight(52),
        textStyle: AppTextStyles.button,
        side: const BorderSide(color: AppColors.border),
        shape: shape,
      ),
      child: child,
    );
  }
}
