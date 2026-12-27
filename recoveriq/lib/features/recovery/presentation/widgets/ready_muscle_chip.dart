import 'package:flutter/material.dart';
import 'package:recoveriq/core/constants/app_colors.dart';
import 'package:recoveriq/core/constants/app_spacing.dart';
import 'package:recoveriq/core/constants/app_strings.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_readiness.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_status.dart';
import 'package:recoveriq/shared/theme/app_text_styles.dart';

/// Compact pill for a muscle that can be trained now.
class ReadyMuscleChip extends StatelessWidget {
  /// Creates a chip for [muscle].
  const ReadyMuscleChip({required this.muscle, super.key});

  /// The muscle to display.
  final MuscleReadiness muscle;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          border: Border.all(color: AppColors.border),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm + AppSpacing.xs,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  AppStrings.muscleGroupLabels[muscle.muscleGroupId] ??
                      muscle.muscleGroupId,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                AppStrings.percent(muscle.recoveryPercent),
                style: AppTextStyles.caption.copyWith(
                  color: muscle.status.color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
