import 'package:flutter/material.dart';

import 'package:recoveriq/core/constants/app_spacing.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_status.dart';
import 'package:recoveriq/shared/theme/app_text_styles.dart';

/// Small pill showing a [RecoveryStatus] as a colored dot plus label.
class RecoveryBadge extends StatelessWidget {
  /// Creates a badge for [status].
  const RecoveryBadge({required this.status, super.key});

  /// The status to display.
  final RecoveryStatus status;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: status.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm + AppSpacing.xs,
          vertical: AppSpacing.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: status.color,
                shape: BoxShape.circle,
              ),
              child: const SizedBox(width: 8, height: 8),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              status.label,
              style: AppTextStyles.caption.copyWith(color: status.color),
            ),
          ],
        ),
      ),
    );
  }
}
