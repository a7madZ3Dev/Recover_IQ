import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:recoveriq/core/constants/app_colors.dart';
import 'package:recoveriq/core/constants/app_spacing.dart';
import 'package:recoveriq/core/constants/app_strings.dart';
import 'package:recoveriq/features/workout/data/datasources/exercise_catalog.dart';
import 'package:recoveriq/features/workout/presentation/providers/workout_form_provider.dart';
import 'package:recoveriq/features/workout/presentation/providers/workout_form_state.dart';
import 'package:recoveriq/features/workout/presentation/widgets/add_set_sheet.dart';
import 'package:recoveriq/shared/theme/app_text_styles.dart';
import 'package:recoveriq/shared/widgets/app_button.dart';
import 'package:recoveriq/shared/widgets/app_card.dart';

/// Full-screen workout logging form (pushed outside the tab shell).
class LogWorkoutScreen extends ConsumerWidget {
  /// Creates the log workout screen.
  const LogWorkoutScreen({super.key});

  Future<void> _pickDate(
    BuildContext context,
    WidgetRef ref,
    DateTime current,
  ) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      ref
          .read(workoutFormProvider.notifier)
          .setPerformedAt(
            DateTime(
              picked.year,
              picked.month,
              picked.day,
              current.hour,
              current.minute,
            ),
          );
    }
  }

  /// Pops immediately when nothing was entered; otherwise asks to discard.
  Future<void> _close(BuildContext context, WidgetRef ref) async {
    if (!ref.read(workoutFormProvider).hasUnsavedInput) {
      context.pop();
      return;
    }
    final discard = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceElevated,
        title: const Text(AppStrings.discardWorkoutTitle),
        content: const Text(AppStrings.discardWorkoutMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(AppStrings.keepEditing),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              AppStrings.discard,
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
    if ((discard ?? false) && context.mounted) {
      ref.read(workoutFormProvider.notifier).reset();
      context.pop();
    }
  }

  Future<void> _save(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final success = await ref.read(workoutFormProvider.notifier).save();
    if (success) {
      router.pop();
      messenger.showSnackBar(
        const SnackBar(content: Text(AppStrings.workoutLogged)),
      );
    } else {
      messenger.showSnackBar(
        const SnackBar(content: Text(AppStrings.workoutSaveFailed)),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = ref.watch(workoutFormProvider);
    final notifier = ref.read(workoutFormProvider.notifier);
    final canSave = form.sets.isNotEmpty && !form.isSaving;

    return PopScope(
      // System back pops freely only when there is nothing to lose.
      canPop: !form.hasUnsavedInput,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close(context, ref);
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(AppStrings.logWorkout),
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => _close(context, ref),
          ),
          actions: [
            TextButton(
              onPressed: canSave ? () => _save(context, ref) : null,
              child: const Text(AppStrings.save),
            ),
          ],
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              AppCard(
                onTap: () => _pickDate(context, ref, form.performedAt),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_rounded,
                      size: 20,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: AppSpacing.sm + AppSpacing.xs),
                    Text(
                      DateFormat('EEE, MMM d').format(form.performedAt),
                      style: AppTextStyles.body,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              for (final (index, draft) in form.sets.indexed)
                Dismissible(
                  key: ValueKey('draft-$index-${draft.exerciseId}'),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) => notifier.removeSet(index),
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: AppSpacing.md),
                    color: AppColors.error,
                    child: const Icon(Icons.delete_rounded),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: AppCard(
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  ExerciseCatalog.byId(
                                        draft.exerciseId,
                                      )?.name ??
                                      draft.exerciseId,
                                  style: AppTextStyles.title,
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  AppStrings.setSummary(
                                    draft.sets,
                                    draft.reps,
                                    draft.weightKg,
                                  ),
                                  style: AppTextStyles.bodySecondary,
                                ),
                              ],
                            ),
                          ),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.sm + AppSpacing.xs,
                                vertical: AppSpacing.xs,
                              ),
                              child: Text(
                                AppStrings.rpeBadge(draft.rpe),
                                style: AppTextStyles.caption.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: AppSpacing.xs),
              AppButton.secondary(AppStrings.addExercise, () async {
                final draft = await showAddSetSheet(context);
                if (draft != null) notifier.addSet(draft);
              }, icon: Icons.add),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                initialValue: form.notes,
                maxLines: 3,
                minLines: 1,
                decoration: const InputDecoration(hintText: AppStrings.notes),
                style: AppTextStyles.body,
                onChanged: notifier.setNotes,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
