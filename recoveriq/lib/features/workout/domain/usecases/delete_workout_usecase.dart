import 'package:recoveriq/features/recovery/domain/usecases/rebuild_recovery_usecase.dart';
import 'package:recoveriq/features/workout/domain/repositories/workout_repository.dart';
import 'package:recoveriq/features/workout/domain/usecases/workout_fatigue_inputs.dart';

/// Deletes a workout and removes the fatigue it caused.
class DeleteWorkoutUseCase {
  /// Creates the use case.
  DeleteWorkoutUseCase(this._workoutRepository, this._rebuildRecoveryUseCase);

  final WorkoutRepository _workoutRepository;
  final RebuildRecoveryUseCase _rebuildRecoveryUseCase;

  /// Permanently deletes the workout with [id], then recalculates recovery
  /// from the workouts that remain.
  Future<void> execute(String id) async {
    await _workoutRepository.delete(id);
    final remaining = await _workoutRepository.getAll();
    await _rebuildRecoveryUseCase.execute(remaining.toTrainingSessions());
  }
}
