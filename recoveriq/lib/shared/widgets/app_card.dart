import 'package:flutter/material.dart';

import 'package:recoveriq/core/constants/app_colors.dart';
import 'package:recoveriq/core/constants/app_spacing.dart';

/// Standard surface card: dark surface, large radius, hairline border.
class AppCard extends StatelessWidget {
  /// Creates a card wrapping [child].
  const AppCard({required this.child, this.onTap, this.padding, super.key});

  /// Card content.
  final Widget child;

  /// Optional tap handler; wraps content in an [InkWell] when provided.
  final VoidCallback? onTap;

  /// Overrides the default [AppSpacing.md] padding.
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSpacing.radiusLg);
    final content = Padding(
      padding: padding ?? const EdgeInsets.all(AppSpacing.md),
      child: child,
    );

    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: const BorderSide(color: AppColors.border),
      ),
      child: onTap == null
          ? content
          : InkWell(onTap: onTap, borderRadius: radius, child: content),
    );
  }
}
