import 'package:freezed_annotation/freezed_annotation.dart';

part 'exercise_set.freezed.dart';

/// One logged exercise entry within a workout.
@freezed
class ExerciseSet with _$ExerciseSet {
  /// Creates an exercise set.
  const factory ExerciseSet({
    /// Catalog exercise this entry was logged against.
    required String exerciseId,

    /// Primary muscle group, denormalized for fast recovery queries.
    required String muscleGroupId,
    required int sets,
    required int reps,
    required double weightKg,
    required int rpe,
  }) = _ExerciseSet;
}
