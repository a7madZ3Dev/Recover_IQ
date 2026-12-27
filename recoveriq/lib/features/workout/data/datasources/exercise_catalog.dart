import 'package:recoveriq/features/workout/domain/entities/exercise.dart';

/// Static catalog of common exercises covering all 15 muscle groups.
abstract final class ExerciseCatalog {
  /// All catalog exercises.
  static const List<Exercise> all = [
    // Chest
    Exercise(
      id: 'bench_press',
      name: 'Bench Press',
      primaryMuscleGroupId: 'chest',
      secondaryMuscleGroupIds: ['front_delts', 'triceps'],
    ),
    Exercise(
      id: 'incline_db_press',
      name: 'Incline DB Press',
      primaryMuscleGroupId: 'chest',
      secondaryMuscleGroupIds: ['front_delts', 'triceps'],
    ),
    Exercise(
      id: 'cable_fly',
      name: 'Cable Fly',
      primaryMuscleGroupId: 'chest',
    ),
    Exercise(
      id: 'push_up',
      name: 'Push-Up',
      primaryMuscleGroupId: 'chest',
      secondaryMuscleGroupIds: ['front_delts', 'triceps'],
    ),
    // Back
    Exercise(
      id: 'pull_up',
      name: 'Pull-Up',
      primaryMuscleGroupId: 'lats',
      secondaryMuscleGroupIds: ['biceps'],
    ),
    Exercise(
      id: 'lat_pulldown',
      name: 'Lat Pulldown',
      primaryMuscleGroupId: 'lats',
      secondaryMuscleGroupIds: ['biceps'],
    ),
    Exercise(
      id: 'barbell_row',
      name: 'Barbell Row',
      primaryMuscleGroupId: 'upper_back',
      secondaryMuscleGroupIds: ['lats', 'biceps'],
    ),
    Exercise(
      id: 'seated_cable_row',
      name: 'Seated Cable Row',
      primaryMuscleGroupId: 'upper_back',
      secondaryMuscleGroupIds: ['lats', 'biceps'],
    ),
    Exercise(
      id: 'deadlift',
      name: 'Deadlift',
      primaryMuscleGroupId: 'lower_back',
      secondaryMuscleGroupIds: ['glutes', 'hamstrings', 'upper_back'],
    ),
    Exercise(
      id: 'back_extension',
      name: 'Back Extension',
      primaryMuscleGroupId: 'lower_back',
      secondaryMuscleGroupIds: ['glutes', 'hamstrings'],
    ),
    // Shoulders
    Exercise(
      id: 'overhead_press',
      name: 'Overhead Press',
      primaryMuscleGroupId: 'front_delts',
      secondaryMuscleGroupIds: ['side_delts', 'triceps'],
    ),
    Exercise(
      id: 'db_shoulder_press',
      name: 'DB Shoulder Press',
      primaryMuscleGroupId: 'front_delts',
      secondaryMuscleGroupIds: ['side_delts', 'triceps'],
    ),
    Exercise(
      id: 'lateral_raise',
      name: 'Lateral Raise',
      primaryMuscleGroupId: 'side_delts',
    ),
    Exercise(
      id: 'cable_lateral_raise',
      name: 'Cable Lateral Raise',
      primaryMuscleGroupId: 'side_delts',
    ),
    Exercise(
      id: 'face_pull',
      name: 'Face Pull',
      primaryMuscleGroupId: 'rear_delts',
      secondaryMuscleGroupIds: ['upper_back'],
    ),
    Exercise(
      id: 'reverse_fly',
      name: 'Reverse Fly',
      primaryMuscleGroupId: 'rear_delts',
    ),
    // Arms
    Exercise(
      id: 'barbell_curl',
      name: 'Barbell Curl',
      primaryMuscleGroupId: 'biceps',
      secondaryMuscleGroupIds: ['forearms'],
    ),
    Exercise(
      id: 'hammer_curl',
      name: 'Hammer Curl',
      primaryMuscleGroupId: 'biceps',
      secondaryMuscleGroupIds: ['forearms'],
    ),
    Exercise(
      id: 'triceps_pushdown',
      name: 'Triceps Pushdown',
      primaryMuscleGroupId: 'triceps',
    ),
    Exercise(
      id: 'skull_crusher',
      name: 'Skull Crusher',
      primaryMuscleGroupId: 'triceps',
    ),
    Exercise(
      id: 'wrist_curl',
      name: 'Wrist Curl',
      primaryMuscleGroupId: 'forearms',
    ),
    Exercise(
      id: 'farmers_carry',
      name: "Farmer's Carry",
      primaryMuscleGroupId: 'forearms',
      secondaryMuscleGroupIds: ['upper_back', 'abs'],
    ),
    // Legs
    Exercise(
      id: 'squat',
      name: 'Squat',
      primaryMuscleGroupId: 'quads',
      secondaryMuscleGroupIds: ['glutes', 'lower_back'],
    ),
    Exercise(
      id: 'leg_press',
      name: 'Leg Press',
      primaryMuscleGroupId: 'quads',
      secondaryMuscleGroupIds: ['glutes'],
    ),
    Exercise(
      id: 'leg_extension',
      name: 'Leg Extension',
      primaryMuscleGroupId: 'quads',
    ),
    Exercise(
      id: 'walking_lunge',
      name: 'Walking Lunge',
      primaryMuscleGroupId: 'quads',
      secondaryMuscleGroupIds: ['glutes', 'hamstrings'],
    ),
    Exercise(
      id: 'romanian_deadlift',
      name: 'Romanian Deadlift',
      primaryMuscleGroupId: 'hamstrings',
      secondaryMuscleGroupIds: ['glutes', 'lower_back'],
    ),
    Exercise(
      id: 'leg_curl',
      name: 'Leg Curl',
      primaryMuscleGroupId: 'hamstrings',
    ),
    Exercise(
      id: 'hip_thrust',
      name: 'Hip Thrust',
      primaryMuscleGroupId: 'glutes',
      secondaryMuscleGroupIds: ['hamstrings'],
    ),
    Exercise(
      id: 'standing_calf_raise',
      name: 'Standing Calf Raise',
      primaryMuscleGroupId: 'calves',
    ),
    Exercise(
      id: 'seated_calf_raise',
      name: 'Seated Calf Raise',
      primaryMuscleGroupId: 'calves',
    ),
    // Core
    Exercise(
      id: 'plank',
      name: 'Plank',
      primaryMuscleGroupId: 'abs',
    ),
    Exercise(
      id: 'cable_crunch',
      name: 'Cable Crunch',
      primaryMuscleGroupId: 'abs',
    ),
    Exercise(
      id: 'hanging_leg_raise',
      name: 'Hanging Leg Raise',
      primaryMuscleGroupId: 'abs',
      secondaryMuscleGroupIds: ['forearms'],
    ),
  ];

  /// Returns the exercise with [id], or null if unknown.
  static Exercise? byId(String id) {
    for (final exercise in all) {
      if (exercise.id == id) return exercise;
    }
    return null;
  }

  /// Exercises whose primary or secondary muscles include [muscleGroupId].
  static List<Exercise> byMuscleGroup(String muscleGroupId) {
    return all
        .where(
          (e) =>
              e.primaryMuscleGroupId == muscleGroupId ||
              e.secondaryMuscleGroupIds.contains(muscleGroupId),
        )
        .toList();
  }
}
