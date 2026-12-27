import 'package:recoveriq/features/recovery/domain/usecases/rebuild_recovery_usecase.dart';
import 'package:recoveriq/features/workout/domain/entities/workout.dart';
import 'package:recoveriq/features/workout/domain/repositories/workout_repository.dart';
import 'package:recoveriq/features/workout/domain/usecases/workout_fatigue_inputs.dart';

/// Persists a workout and updates recovery to include it.
class LogWorkoutUseCase {
  /// Creates the use case.
  LogWorkoutUseCase(this._workoutRepository, this._rebuildRecoveryUseCase);

  final WorkoutRepository _workoutRepository;
  final RebuildRecoveryUseCase _rebuildRecoveryUseCase;

  /// Saves [workout], then recalculates recovery from the full history.
  ///
  /// Replaying everything keeps recovery correct when [workout] is dated
  /// before workouts that were already logged.
  Future<void> execute(Workout workout) async {
    await _workoutRepository.save(workout);
    final history = await _workoutRepository.getAll();
    await _rebuildRecoveryUseCase.execute(history.toTrainingSessions());
  }
}
