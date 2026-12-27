import 'package:flutter/material.dart';
import 'package:recoveriq/core/constants/app_colors.dart';
import 'package:recoveriq/core/constants/app_spacing.dart';
import 'package:recoveriq/core/constants/app_strings.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_readiness.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_status.dart';
import 'package:recoveriq/shared/theme/app_text_styles.dart';
import 'package:recoveriq/shared/widgets/app_card.dart';
import 'package:recoveriq/shared/widgets/recovery_badge.dart';

/// Detail card for a muscle that is still recovering: progress, status, and
/// an estimate of when it will be ready.
class MuscleStatusCard extends StatelessWidget {
  /// Creates a card for [muscle].
  const MuscleStatusCard({required this.muscle, super.key});

  /// The muscle to display.
  final MuscleReadiness muscle;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    AppStrings.muscleGroupLabels[muscle.muscleGroupId] ??
                        muscle.muscleGroupId,
                    style: AppTextStyles.title,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  AppStrings.percent(muscle.recoveryPercent),
                  style: AppTextStyles.title.copyWith(
                    color: muscle.status.color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            ExcludeSemantics(
              child: LinearProgressIndicator(
                value: muscle.recoveryPercent / 100,
                minHeight: AppSpacing.sm,
                color: muscle.status.color,
                backgroundColor: AppColors.surfaceElevated,
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              ),
            ),
            const SizedBox(height: AppSpacing.sm + AppSpacing.xs),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                RecoveryBadge(status: muscle.status),
                Text(
                  AppStrings.readyIn(muscle.timeUntilReady),
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
