import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recoveriq/features/workout/data/datasources/exercise_catalog.dart';
import 'package:recoveriq/features/workout/domain/entities/exercise_set.dart';
import 'package:recoveriq/features/workout/domain/entities/workout.dart';
import 'package:recoveriq/features/workout/presentation/providers/workout_form_state.dart';
import 'package:recoveriq/features/workout/presentation/providers/workout_providers.dart';
import 'package:uuid/uuid.dart';

/// Manages the in-progress workout draft.
///
/// The draft lives only while the form is open, so every new form starts
/// empty and dated now.
class WorkoutFormNotifier extends AutoDisposeNotifier<WorkoutFormState> {
  @override
  WorkoutFormState build() => WorkoutFormState(performedAt: DateTime.now());

  /// Appends [draft] to the workout.
  void addSet(DraftSet draft) {
    state = state.copyWith(sets: [...state.sets, draft]);
  }

  /// Removes the set at [index].
  void removeSet(int index) {
    final sets = [...state.sets]..removeAt(index);
    state = state.copyWith(sets: sets);
  }

  /// Replaces the set at [index] with [draft].
  void updateSet(int index, DraftSet draft) {
    final sets = [...state.sets];
    sets[index] = draft;
    state = state.copyWith(sets: sets);
  }

  /// Sets the workout notes.
  void setNotes(String notes) {
    state = state.copyWith(notes: notes.isEmpty ? null : notes);
  }

  /// Sets when the workout was performed.
  void setPerformedAt(DateTime performedAt) {
    state = state.copyWith(performedAt: performedAt);
  }

  /// Discards the draft and starts a fresh one.
  void reset() {
    state = WorkoutFormState(performedAt: DateTime.now());
  }

  /// Builds a [Workout] from the draft, logs it via the log-workout use
  /// case, and resets the form on success. Returns whether saving succeeded.
  Future<bool> save() async {
    if (state.sets.isEmpty || state.isSaving) return false;
    state = state.copyWith(isSaving: true);
    try {
      final workout = Workout(
        id: const Uuid().v4(),
        performedAt: state.performedAt,
        notes: state.notes,
        sets: state.sets.map((draft) {
          final exercise = ExerciseCatalog.byId(draft.exerciseId);
          return ExerciseSet(
            exerciseId: draft.exerciseId,
            muscleGroupId: exercise?.primaryMuscleGroupId ?? '',
            sets: draft.sets,
            reps: draft.reps,
            weightKg: draft.weightKg,
            rpe: draft.rpe,
          );
        }).toList(),
      );
      await ref.read(logWorkoutUseCaseProvider).execute(workout);
      state = WorkoutFormState(performedAt: DateTime.now());
      return true;
    } on Exception {
      state = state.copyWith(isSaving: false);
      return false;
    }
  }
}

/// The in-progress workout draft.
final workoutFormProvider =
    NotifierProvider.autoDispose<WorkoutFormNotifier, WorkoutFormState>(
  WorkoutFormNotifier.new,
);
