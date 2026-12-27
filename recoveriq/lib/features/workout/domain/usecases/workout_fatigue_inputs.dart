import 'package:recoveriq/core/recovery/models/fatigue_input.dart';
import 'package:recoveriq/features/recovery/domain/usecases/rebuild_recovery_usecase.dart';
import 'package:recoveriq/features/workout/data/datasources/exercise_catalog.dart';
import 'package:recoveriq/features/workout/domain/entities/workout.dart';

/// Converts a logged workout into stimuli for the SRA engine.
extension WorkoutFatigueInputs on Workout {
  /// Expands each set into per-muscle [FatigueInput]s: the primary muscle
  /// gets the full stimulus, each secondary muscle gets it at half weight.
  List<FatigueInput> toFatigueInputs() => [
    for (final set in sets) ...[
      FatigueInput(
        muscleGroupId: set.muscleGroupId,
        sets: set.sets,
        reps: set.reps,
        weightKg: set.weightKg,
        rpe: set.rpe,
      ),
      for (final secondaryId
          in ExerciseCatalog.byId(set.exerciseId)?.secondaryMuscleGroupIds ??
              const <String>[])
        FatigueInput(
          muscleGroupId: secondaryId,
          sets: set.sets,
          reps: set.reps,
          weightKg: set.weightKg * 0.5,
          rpe: set.rpe,
        ),
    ],
  ];
}

/// Converts workout history into sessions the recovery engine can replay.
extension WorkoutTrainingSessions on Iterable<Workout> {
  /// One [TrainingSession] per workout.
  List<TrainingSession> toTrainingSessions() => [
    for (final workout in this)
      (performedAt: workout.performedAt, inputs: workout.toFatigueInputs()),
  ];
}
