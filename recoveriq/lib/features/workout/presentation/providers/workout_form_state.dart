import 'package:freezed_annotation/freezed_annotation.dart';

part 'workout_form_state.freezed.dart';

/// One exercise entry in the in-progress workout draft.
@freezed
class DraftSet with _$DraftSet {
  /// Creates a draft set.
  const factory DraftSet({
    required String exerciseId,
    required int sets,
    required int reps,
    required double weightKg,
    required int rpe,
  }) = _DraftSet;
}

/// State of the workout logging form.
@freezed
class WorkoutFormState with _$WorkoutFormState {
  /// Creates the form state.
  const factory WorkoutFormState({
    required DateTime performedAt,
    @Default(<DraftSet>[]) List<DraftSet> sets,
    String? notes,
    @Default(false) bool isSaving,
  }) = _WorkoutFormState;
}

/// Derived values for [WorkoutFormState].
extension WorkoutFormStateX on WorkoutFormState {
  /// Whether closing the form would lose something the user entered.
  bool get hasUnsavedInput => sets.isNotEmpty || notes != null;
}
