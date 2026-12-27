import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recoveriq/core/constants/app_colors.dart';
import 'package:recoveriq/core/constants/app_spacing.dart';
import 'package:recoveriq/core/constants/app_strings.dart';
import 'package:recoveriq/features/recovery/presentation/providers/recovery_providers.dart';
import 'package:recoveriq/features/recovery/presentation/widgets/check_in_sheet.dart';
import 'package:recoveriq/shared/theme/app_text_styles.dart';
import 'package:recoveriq/shared/widgets/app_card.dart';

/// Prompts for today's sleep and soreness, or summarizes them once entered.
class CheckInCard extends ConsumerWidget {
  /// Creates the card.
  const CheckInCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final checkIn = ref.watch(todayCheckInProvider);

    return AppCard(
      onTap: () => showCheckInSheet(context),
      child: Row(
        children: [
          const Icon(Icons.bedtime_outlined, color: AppColors.primary),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(AppStrings.dailyCheckIn, style: AppTextStyles.title),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  checkIn == null
                      ? AppStrings.checkInPrompt
                      : AppStrings.checkInSummary(
                          checkIn.sleepQuality,
                          checkIn.soreness.length,
                        ),
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Icon(
            checkIn == null ? Icons.chevron_right_rounded : Icons.edit_outlined,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }
}
