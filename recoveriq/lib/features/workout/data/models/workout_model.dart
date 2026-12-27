import 'package:isar/isar.dart';

import 'package:recoveriq/features/workout/domain/entities/exercise_set.dart';
import 'package:recoveriq/features/workout/domain/entities/workout.dart';

part 'workout_model.g.dart';

@collection
class WorkoutModel {
  Id id = Isar.autoIncrement;

  late String workoutId;
  late DateTime performedAt;
  late List<ExerciseSetModel> sets;
  String? notes;

  WorkoutModel();

  static WorkoutModel fromEntity(Workout workout) => WorkoutModel()
    ..workoutId = workout.id
    ..performedAt = workout.performedAt
    ..sets = workout.sets.map(ExerciseSetModel.fromEntity).toList()
    ..notes = workout.notes;

  Workout toEntity() => Workout(
        id: workoutId,
        performedAt: performedAt,
        sets: sets.map((s) => s.toEntity()).toList(),
        notes: notes,
      );
}

@embedded
class ExerciseSetModel {
  late String exerciseId;
  late String muscleGroupId;
  late int sets;
  late int reps;
  late double weightKg;
  late int rpe;

  ExerciseSetModel();

  static ExerciseSetModel fromEntity(ExerciseSet s) => ExerciseSetModel()
    ..exerciseId = s.exerciseId
    ..muscleGroupId = s.muscleGroupId
    ..sets = s.sets
    ..reps = s.reps
    ..weightKg = s.weightKg
    ..rpe = s.rpe;

  ExerciseSet toEntity() => ExerciseSet(
        exerciseId: exerciseId,
        muscleGroupId: muscleGroupId,
        sets: sets,
        reps: reps,
        weightKg: weightKg,
        rpe: rpe,
      );
}
