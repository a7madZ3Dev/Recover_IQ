import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recoveriq/core/constants/app_colors.dart';
import 'package:recoveriq/core/constants/app_spacing.dart';
import 'package:recoveriq/core/constants/app_strings.dart';
import 'package:recoveriq/core/constants/muscle_groups.dart';
import 'package:recoveriq/features/recovery/presentation/providers/check_in_form_provider.dart';
import 'package:recoveriq/shared/theme/app_text_styles.dart';
import 'package:recoveriq/shared/widgets/app_button.dart';

/// Opens the daily check-in sheet.
Future<void> showCheckInSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.surfaceElevated,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusLg),
      ),
    ),
    builder: (context) => const CheckInSheet(),
  );
}

/// Form for last night's sleep and today's sore muscles.
class CheckInSheet extends ConsumerWidget {
  /// Creates the sheet.
  const CheckInSheet({super.key});

  Future<void> _save(BuildContext context, WidgetRef ref) async {
    final saved = await ref.read(checkInFormProvider.notifier).save();
    if (saved && context.mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = ref.watch(checkInFormProvider);
    final notifier = ref.read(checkInFormProvider.notifier);
    final soreness = form.draft.soreness;

    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.75,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      AppStrings.dailyCheckIn,
                      style: AppTextStyles.headline,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _RatingSlider(
                      label: AppStrings.sleepQualityLabel,
                      value: form.draft.sleepQuality,
                      max: 10,
                      onChanged: notifier.setSleepQuality,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    const Text(
                      AppStrings.sorenessLabel,
                      style: AppTextStyles.body,
                    ),
                    const Text(
                      AppStrings.sorenessHint,
                      style: AppTextStyles.caption,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.sm,
                      children: [
                        for (final groupId in kMuscleGroups)
                          FilterChip(
                            label: Text(_muscleLabel(groupId)),
                            selected: soreness.containsKey(groupId),
                            onSelected: (_) => notifier.toggleSore(groupId),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    for (final groupId in kMuscleGroups)
                      if (soreness[groupId] case final level?)
                        _RatingSlider(
                          key: ValueKey(groupId),
                          label: _muscleLabel(groupId),
                          value: level,
                          max: 5,
                          onChanged: (level) =>
                              notifier.setSoreness(groupId, level),
                        ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            if (form.saveFailed) ...[
              Text(
                AppStrings.checkInSaveFailed,
                style: AppTextStyles.body.copyWith(color: AppColors.error),
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
            AppButton.primary(
              AppStrings.save,
              () => _save(context, ref),
              isLoading: form.isSaving,
            ),
          ],
        ),
      ),
    );
  }

  static String _muscleLabel(String groupId) =>
      AppStrings.muscleGroupLabels[groupId] ?? groupId;
}

class _RatingSlider extends StatelessWidget {
  const _RatingSlider({
    required this.label,
    required this.value,
    required this.max,
    required this.onChanged,
    super.key,
  });

  final String label;
  final int value;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: AppTextStyles.body)),
            const SizedBox(width: AppSpacing.sm),
            Text(
              AppStrings.rating(value, max),
              style: AppTextStyles.title.copyWith(color: AppColors.primary),
            ),
          ],
        ),
        Slider(
          value: value.toDouble(),
          min: 1,
          max: max.toDouble(),
          divisions: max - 1,
          semanticFormatterCallback: (value) =>
              '$label ${AppStrings.rating(value.round(), max)}',
          onChanged: (value) => onChanged(value.round()),
        ),
      ],
    );
  }
}
