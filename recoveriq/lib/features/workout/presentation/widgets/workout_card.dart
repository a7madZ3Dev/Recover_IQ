import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:recoveriq/core/constants/app_colors.dart';
import 'package:recoveriq/core/constants/app_spacing.dart';
import 'package:recoveriq/core/constants/app_strings.dart';
import 'package:recoveriq/features/workout/domain/entities/workout.dart';
import 'package:recoveriq/features/workout/presentation/providers/workout_providers.dart';
import 'package:recoveriq/shared/theme/app_text_styles.dart';
import 'package:recoveriq/shared/widgets/app_card.dart';

/// Summary card for one logged workout; long-press to delete.
class WorkoutCard extends ConsumerWidget {
  /// Creates a card for [workout].
  const WorkoutCard({required this.workout, super.key});

  /// The workout to summarize.
  final Workout workout;

  String _relativeDate(DateTime date) {
    final now = DateTime.now();
    final day = DateTime(date.year, date.month, date.day);
    final today = DateTime(now.year, now.month, now.day);
    final difference = today.difference(day).inDays;
    if (difference == 0) return AppStrings.today;
    if (difference == 1) return AppStrings.yesterday;
    return DateFormat('MMM d').format(date);
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceElevated,
        title: const Text(AppStrings.deleteWorkoutTitle),
        content: const Text(AppStrings.deleteWorkoutMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              AppStrings.delete,
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      await ref.read(deleteWorkoutUseCaseProvider).execute(workout.id);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalSets = workout.sets.fold<int>(0, (sum, s) => sum + s.sets);
    final totalVolume = workout.sets.fold<double>(
      0,
      (sum, s) => sum + s.sets * s.reps * s.weightKg,
    );
    final muscleGroups =
        workout.sets.map((s) => s.muscleGroupId).toSet().toList();

    return GestureDetector(
      onLongPress: () => _confirmDelete(context, ref),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _relativeDate(workout.performedAt),
                  style: AppTextStyles.title,
                ),
                Text(
                  '${AppStrings.setsCount(totalSets)} · '
                  '${AppStrings.volumeKg(
                    NumberFormat('#,##0').format(totalVolume),
                  )}',
                  style: AppTextStyles.caption,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                for (final groupId in muscleGroups)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceElevated,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusFull),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm + AppSpacing.xs,
                        vertical: AppSpacing.xs,
                      ),
                      child: Text(
                        AppStrings.muscleGroupLabels[groupId] ?? groupId,
                        style: AppTextStyles.caption,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
