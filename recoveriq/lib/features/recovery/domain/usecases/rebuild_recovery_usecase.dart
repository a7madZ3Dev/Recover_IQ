import 'package:recoveriq/core/recovery/models/fatigue_input.dart';
import 'package:recoveriq/core/recovery/sra_calculator.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';
import 'package:recoveriq/features/recovery/domain/repositories/recovery_repository.dart';

/// The fatigue stimuli of one training session and when it happened.
typedef TrainingSession = ({DateTime performedAt, List<FatigueInput> inputs});

/// Recalculates recovery from scratch out of the full training history.
///
/// Fatigue cannot simply be subtracted when a session is removed, because
/// decay and the 0–100 clamp have already been applied on top of it.
class RebuildRecoveryUseCase {
  /// Creates the use case.
  RebuildRecoveryUseCase(this._repository);

  final RecoveryRepository _repository;

  /// Replays [sessions] in chronological order and replaces every stored
  /// muscle state with the result. Muscles no session trains are cleared.
  Future<void> execute(List<TrainingSession> sessions) async {
    final chronological = [...sessions]
      ..sort((a, b) => a.performedAt.compareTo(b.performedAt));
    final states = <String, MuscleState>{};

    for (final session in chronological) {
      final updates = SraCalculator.applyWorkout(
        inputs: session.inputs,
        currentStates: states.values.toList(),
        now: session.performedAt,
      );
      for (final MapEntry(key: groupId, value: fatigue) in updates.entries) {
        states[groupId] = MuscleState(
          muscleGroupId: groupId,
          fatigueScore: fatigue,
          lastUpdated: session.performedAt,
          status: SraCalculator.statusForScore(fatigue),
        );
      }
    }

    await _repository.replaceAllMuscleStates(states.values.toList());
  }
}
