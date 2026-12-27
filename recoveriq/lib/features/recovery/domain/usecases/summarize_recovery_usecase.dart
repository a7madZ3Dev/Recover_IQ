import 'package:recoveriq/core/constants/muscle_groups.dart';
import 'package:recoveriq/core/recovery/sra_calculator.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_readiness.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_status.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_summary.dart';

/// Projects stored muscle states to a point in time for display.
///
/// Stored fatigue is only accurate as of each state's `lastUpdated`, so decay
/// is applied here on every read. Nothing is persisted.
class SummarizeRecoveryUseCase {
  /// Creates the use case.
  const SummarizeRecoveryUseCase();

  /// Summarizes [states] as of [now]. Every muscle in [kMuscleGroups] is
  /// included; one that has never been trained counts as fully recovered.
  RecoverySummary execute({
    required List<MuscleState> states,
    required DateTime now,
  }) {
    final fatigueByGroup = {
      for (final state in SraCalculator.refreshAllStates(
        states: states,
        now: now,
      ))
        state.muscleGroupId: state.fatigueScore,
    };

    final ready = <MuscleReadiness>[];
    final recovering = <MuscleReadiness>[];
    var totalFatigue = 0.0;

    for (final groupId in kMuscleGroups) {
      final fatigue = fatigueByGroup[groupId] ?? 0;
      totalFatigue += fatigue;

      final muscle = MuscleReadiness(
        muscleGroupId: groupId,
        recoveryPercent: (100 - fatigue).round(),
        status: SraCalculator.statusForScore(fatigue),
        timeUntilReady: SraCalculator.timeUntilReady(fatigue),
      );
      (muscle.status == RecoveryStatus.ready ? ready : recovering).add(muscle);
    }

    recovering.sort((a, b) => a.timeUntilReady.compareTo(b.timeUntilReady));

    return RecoverySummary(
      overallPercent: (100 - totalFatigue / kMuscleGroups.length).round(),
      ready: ready,
      recovering: recovering,
      hasTrackedMuscles: kMuscleGroups.any(fatigueByGroup.containsKey),
    );
  }
}
