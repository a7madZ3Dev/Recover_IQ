import 'package:recoveriq/features/workout/domain/entities/workout.dart';

abstract class WorkoutRepository {
  /// Returns all logged workouts, newest first.
  Future<List<Workout>> getAll();

  /// Returns a single workout by its domain [id], or null if not found.
  Future<Workout?> getById(String id);

  /// Persists a workout (insert or update).
  Future<void> save(Workout workout);

  /// Permanently deletes a workout by its domain [id].
  Future<void> delete(String id);

  /// Emits the full list of workouts whenever any workout changes.
  Stream<List<Workout>> watchAll();
}
