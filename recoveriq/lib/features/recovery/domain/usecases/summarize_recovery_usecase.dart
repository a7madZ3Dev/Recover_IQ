import 'package:recoveriq/core/constants/muscle_groups.dart';
import 'package:recoveriq/core/recovery/models/recovery_input.dart';
import 'package:recoveriq/core/recovery/sra_calculator.dart';
import 'package:recoveriq/features/recovery/domain/entities/daily_check_in.dart';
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

  /// Summarizes [states] as of [now], adjusted by [checkIns]: each day's sleep
  /// sets that day's recovery speed, and today's soreness adds fatigue on top.
  ///
  /// Every muscle in [kMuscleGroups] is
  /// included; one that has never been trained counts as fully recovered.
  RecoverySummary execute({
    required List<MuscleState> states,
    required DateTime now,
    List<DailyCheckIn> checkIns = const [],
  }) {
    final checkInByDay = {
      for (final checkIn in checkIns) checkIn.day: checkIn,
    };
    final sleepQualityByDay = checkInByDay.map(
      (day, checkIn) => MapEntry(day, checkIn.sleepQuality),
    );
    final sorenessToday =
        checkInByDay[now.startOfDay]?.soreness ?? const <String, int>{};
    final fatigueByGroup = {
      for (final state in states)
        state.muscleGroupId: SraCalculator.decayAcrossDays(
          fatigue: state.fatigueScore,
          from: state.lastUpdated,
          to: now,
          sleepQualityByDay: sleepQualityByDay,
        ),
    };

    final ready = <MuscleReadiness>[];
    final recovering = <MuscleReadiness>[];
    var totalFatigue = 0.0;

    for (final groupId in kMuscleGroups) {
      // No time passes here; this only adds the soreness penalty.
      final fatigue = SraCalculator.calculateDecayedFatigue(
        RecoveryInput(
          currentFatigue: fatigueByGroup[groupId] ?? 0,
          lastUpdated: now,
          now: now,
          sorenessOverride: sorenessToday[groupId] ?? 0,
        ),
      );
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
