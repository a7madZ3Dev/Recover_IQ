import 'package:flutter/material.dart';
import 'package:recoveriq/core/constants/app_colors.dart';
import 'package:recoveriq/core/constants/app_spacing.dart';
import 'package:recoveriq/core/constants/app_strings.dart';
import 'package:recoveriq/core/constants/muscle_groups.dart';
import 'package:recoveriq/features/workout/data/datasources/exercise_catalog.dart';
import 'package:recoveriq/features/workout/domain/entities/exercise.dart';
import 'package:recoveriq/features/workout/presentation/providers/workout_form_state.dart';
import 'package:recoveriq/shared/theme/app_text_styles.dart';
import 'package:recoveriq/shared/widgets/app_button.dart';

/// Opens the two-step add-exercise sheet; resolves to the added [DraftSet]
/// or null if dismissed.
Future<DraftSet?> showAddSetSheet(BuildContext context) {
  return showModalBottomSheet<DraftSet>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surfaceElevated,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusLg),
      ),
    ),
    builder: (context) => const AddSetSheet(),
  );
}

/// Two-step flow: pick an exercise, then enter set details.
class AddSetSheet extends StatefulWidget {
  /// Creates the sheet.
  const AddSetSheet({super.key});

  @override
  State<AddSetSheet> createState() => _AddSetSheetState();
}

class _AddSetSheetState extends State<AddSetSheet> {
  Exercise? _selected;
  String _query = '';
  String? _groupFilter;

  int _sets = 3;
  int _reps = 10;
  double _weightKg = 20;
  int _rpe = 7;

  List<Exercise> get _matches {
    return ExerciseCatalog.all.where((e) {
      final matchesQuery =
          _query.isEmpty || e.name.toLowerCase().contains(_query.toLowerCase());
      final matchesGroup = _groupFilter == null ||
          e.primaryMuscleGroupId == _groupFilter ||
          e.secondaryMuscleGroupIds.contains(_groupFilter);
      return matchesQuery && matchesGroup;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.75,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: _selected == null ? _buildPicker() : _buildDetailsForm(),
        ),
      ),
    );
  }

  Widget _buildPicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: const InputDecoration(
            hintText: AppStrings.searchExercises,
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: (value) => setState(() => _query = value),
        ),
        const SizedBox(height: AppSpacing.sm + AppSpacing.xs),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.sm),
                child: ChoiceChip(
                  label: const Text(AppStrings.allGroups),
                  selected: _groupFilter == null,
                  onSelected: (_) => setState(() => _groupFilter = null),
                ),
              ),
              for (final groupId in kMuscleGroups)
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.sm),
                  child: ChoiceChip(
                    label: Text(
                      AppStrings.muscleGroupLabels[groupId] ?? groupId,
                    ),
                    selected: _groupFilter == groupId,
                    onSelected: (_) => setState(() => _groupFilter = groupId),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Expanded(
          child: ListView.builder(
            itemCount: _matches.length,
            itemBuilder: (context, index) {
              final exercise = _matches[index];
              return ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(exercise.name, style: AppTextStyles.body),
                subtitle: Text(
                  AppStrings.muscleGroupLabels[exercise.primaryMuscleGroupId] ??
                      exercise.primaryMuscleGroupId,
                  style: AppTextStyles.caption,
                ),
                onTap: () => setState(() => _selected = exercise),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDetailsForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => setState(() => _selected = null),
            ),
            Expanded(
              child: Text(_selected!.name, style: AppTextStyles.title),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _StepperRow(
          label: AppStrings.setsLabel,
          value: '$_sets',
          onDecrement: _sets > 1 ? () => setState(() => _sets--) : null,
          onIncrement: () => setState(() => _sets++),
        ),
        _StepperRow(
          label: AppStrings.repsLabel,
          value: '$_reps',
          onDecrement: _reps > 1 ? () => setState(() => _reps--) : null,
          onIncrement: () => setState(() => _reps++),
        ),
        _StepperRow(
          label: AppStrings.weightLabel,
          value: _weightKg % 1 == 0
              ? '${_weightKg.toInt()}'
              : _weightKg.toStringAsFixed(1),
          onDecrement: _weightKg > 2.5
              ? () => setState(() => _weightKg -= 2.5)
              : null,
          onIncrement: () => setState(() => _weightKg += 2.5),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(AppStrings.rpeLabel, style: AppTextStyles.body),
            Text(
              '$_rpe',
              style: AppTextStyles.title.copyWith(color: AppColors.primary),
            ),
          ],
        ),
        Slider(
          value: _rpe.toDouble(),
          min: 1,
          max: 10,
          divisions: 9,
          onChanged: (value) => setState(() => _rpe = value.round()),
        ),
        const Spacer(),
        AppButton.primary(
          AppStrings.add,
          () => Navigator.pop(
            context,
            DraftSet(
              exerciseId: _selected!.id,
              sets: _sets,
              reps: _reps,
              weightKg: _weightKg,
              rpe: _rpe,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
      ],
    );
  }
}

class _StepperRow extends StatelessWidget {
  const _StepperRow({
    required this.label,
    required this.value,
    required this.onIncrement,
    this.onDecrement,
  });

  final String label;
  final String value;
  final VoidCallback onIncrement;
  final VoidCallback? onDecrement;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.body),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.remove_circle_outline),
                color: AppColors.textSecondary,
                onPressed: onDecrement,
              ),
              SizedBox(
                width: 56,
                child: Text(
                  value,
                  style: AppTextStyles.title,
                  textAlign: TextAlign.center,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add_circle_outline),
                color: AppColors.primary,
                onPressed: onIncrement,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
