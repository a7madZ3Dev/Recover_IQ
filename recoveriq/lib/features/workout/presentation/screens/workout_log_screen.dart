import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:recoveriq/core/constants/app_spacing.dart';
import 'package:recoveriq/core/constants/app_strings.dart';
import 'package:recoveriq/core/router/app_router.dart';
import 'package:recoveriq/features/workout/presentation/providers/workout_providers.dart';
import 'package:recoveriq/features/workout/presentation/widgets/workout_card.dart';
import 'package:recoveriq/shared/theme/app_text_styles.dart';
import 'package:recoveriq/shared/widgets/empty_state.dart';

/// Workout history list with entry point into the logger.
class WorkoutLogScreen extends ConsumerWidget {
  /// Creates the workout log screen.
  const WorkoutLogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workoutsAsync = ref.watch(workoutsStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.workouts)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.newWorkout),
        child: const Icon(Icons.add),
      ),
      body: workoutsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => const Center(
          child: Text(
            AppStrings.somethingWentWrong,
            style: AppTextStyles.bodySecondary,
          ),
        ),
        data: (workouts) {
          if (workouts.isEmpty) {
            return EmptyState(
              icon: Icons.fitness_center_rounded,
              title: AppStrings.noWorkoutsYet,
              subtitle: AppStrings.logFirstSession,
              actionLabel: AppStrings.logWorkout,
              onAction: () => context.push(AppRoutes.newWorkout),
            );
          }
          final sorted = [...workouts]
            ..sort((a, b) => b.performedAt.compareTo(a.performedAt));
          return ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: sorted.length,
            separatorBuilder: (_, __) =>
                const SizedBox(height: AppSpacing.sm + AppSpacing.xs),
            itemBuilder: (context, index) =>
                WorkoutCard(workout: sorted[index]),
          );
        },
      ),
    );
  }
}
