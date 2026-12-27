import 'package:recoveriq/core/recovery/models/fatigue_input.dart';
import 'package:recoveriq/core/recovery/sra_calculator.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';
import 'package:recoveriq/features/recovery/domain/repositories/recovery_repository.dart';

/// Applies pre-expanded fatigue stimuli to the recovery state.
class ApplyWorkoutUseCase {
  /// Creates the use case.
  ApplyWorkoutUseCase(this._repository);

  final RecoveryRepository _repository;

  /// Decays current muscle fatigue up to [performedAt], applies [inputs],
  /// and persists the updated states.
  Future<void> execute({
    required List<FatigueInput> inputs,
    required DateTime performedAt,
  }) async {
    final currentStates = await _repository.getAllMuscleStates();

    final updates = SraCalculator.applyWorkout(
      inputs: inputs,
      currentStates: currentStates,
      now: performedAt,
    );

    for (final entry in updates.entries) {
      await _repository.saveMuscleState(
        MuscleState(
          muscleGroupId: entry.key,
          fatigueScore: entry.value,
          lastUpdated: performedAt,
          status: SraCalculator.statusForScore(entry.value),
        ),
      );
    }
  }
}
