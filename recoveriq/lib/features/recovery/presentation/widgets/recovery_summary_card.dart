import 'package:flutter/material.dart';
import 'package:recoveriq/core/constants/app_colors.dart';
import 'package:recoveriq/core/constants/app_spacing.dart';
import 'package:recoveriq/core/constants/app_strings.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_status.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_summary.dart';
import 'package:recoveriq/shared/theme/app_text_styles.dart';
import 'package:recoveriq/shared/widgets/app_card.dart';
import 'package:recoveriq/shared/widgets/stat_tile.dart';

/// Hero card: overall recovery ring plus a muscle count per status.
class RecoverySummaryCard extends StatelessWidget {
  /// Creates the card for [summary].
  const RecoverySummaryCard({required this.summary, super.key});

  /// The recovery snapshot to display.
  final RecoverySummary summary;

  @override
  Widget build(BuildContext context) {
    final counts = {
      RecoveryStatus.ready: summary.ready.length,
      RecoveryStatus.moderate: summary.moderateCount,
      RecoveryStatus.fatigued: summary.fatiguedCount,
    };

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          Row(
            children: [
              _RecoveryRing(percent: summary.overallPercent),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      AppStrings.overallRecovery,
                      style: AppTextStyles.title,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      AppStrings.averageAcrossMuscles(summary.muscleCount),
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              for (final MapEntry(key: status, value: count) in counts.entries)
                Expanded(
                  child: MergeSemantics(
                    child: StatTile(
                      value: '$count',
                      label: status.label,
                      color: status.color,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RecoveryRing extends StatelessWidget {
  const _RecoveryRing({required this.percent});

  static const double _size = AppSpacing.xxl * 2;

  final int percent;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: _size,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ExcludeSemantics(
            child: CircularProgressIndicator(
              value: percent / 100,
              strokeWidth: AppSpacing.sm,
              strokeCap: StrokeCap.round,
              color: AppColors.primary,
              backgroundColor: AppColors.surfaceElevated,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                AppStrings.percent(percent),
                style: AppTextStyles.headline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
