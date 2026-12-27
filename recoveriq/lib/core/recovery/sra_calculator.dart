import 'dart:math' as math;

import 'package:recoveriq/core/recovery/models/fatigue_input.dart';
import 'package:recoveriq/core/recovery/models/recovery_input.dart';
import 'package:recoveriq/core/recovery/sra_constants.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_status.dart';

/// Pure-Dart implementation of the Stimulus → Recovery → Adaptation model.
///
/// Each method is static and side-effect free, so the engine can be unit
/// tested without Flutter, Isar, or any clock dependency.
abstract final class SraCalculator {
  /// Calculates the fatigue score added by a single exercise set.
  ///
  /// `volumeLoad = sets * reps * weightKg`
  /// `rpeMultiplier = rpe / 10`
  /// `rawFatigue = rpeMultiplier * ln(volumeLoad + 1) * 3.5`
  ///
  /// The `ln` curve dampens very high volumes so fatigue grows sub-linearly.
  /// The result is clamped between [SraConstants.minFatiguePerSet] and
  /// [SraConstants.maxFatiguePerSet].
  static double calculateFatigueStimulus(FatigueInput input) {
    final volumeLoad = input.sets * input.reps * input.weightKg;
    final rpeMultiplier = input.rpe / 10.0;
    final rawFatigue = rpeMultiplier * math.log(volumeLoad + 1) * 3.5;
    return rawFatigue.clamp(
      SraConstants.minFatiguePerSet,
      SraConstants.maxFatiguePerSet,
    );
  }

  /// Calculates the new fatigue score after time-based exponential decay,
  /// modulated by sleep quality, plus a soreness override.
  ///
  /// `sleepMod` is linearly interpolated from [SraConstants.sleepModifierMin]
  /// (sleepQuality = 1) to [SraConstants.sleepModifierMax] (sleepQuality = 10).
  /// A higher modifier shortens the effective half-life → faster recovery.
  ///
  /// `sorenessOverride` (1–5) adds back fatigue proportionally up to
  /// [SraConstants.maxSorenessAddition].
  ///
  /// Result is clamped to [0, 100].
  static double calculateDecayedFatigue(RecoveryInput input) {
    final hoursElapsed =
        input.now.difference(input.lastUpdated).inMinutes / 60.0;
    final sleepMod = _lerp(
      SraConstants.sleepModifierMin,
      SraConstants.sleepModifierMax,
      (input.sleepQuality.clamp(1, 10) - 1) / 9.0,
    );
    final effectiveHalfLife = SraConstants.baseFatigueHalfLifeHours / sleepMod;
    final decayFactor = math.pow(0.5, hoursElapsed / effectiveHalfLife);
    final decayedFatigue = input.currentFatigue * decayFactor;

    final sorenessAddition =
        (input.sorenessOverride.clamp(0, 5) / 5.0) *
            SraConstants.maxSorenessAddition;

    return (decayedFatigue + sorenessAddition).clamp(0.0, 100.0);
  }

  /// Decays [fatigue] between two moments, using each calendar day's own
  /// sleep quality for the hours that fall on that day.
  ///
  /// [sleepQualityByDay] is keyed by local midnight; days without an entry
  /// use [SraConstants.defaultSleepQuality].
  static double decayAcrossDays({
    required double fatigue,
    required DateTime from,
    required DateTime to,
    Map<DateTime, int> sleepQualityByDay = const {},
  }) {
    var remaining = fatigue;
    var start = from;
    while (start.isBefore(to)) {
      final nextDay = DateTime(start.year, start.month, start.day + 1);
      final end = nextDay.isBefore(to) ? nextDay : to;
      remaining = calculateDecayedFatigue(
        RecoveryInput(
          currentFatigue: remaining,
          lastUpdated: start,
          now: end,
          sleepQuality:
              sleepQualityByDay[DateTime(start.year, start.month, start.day)] ??
              SraConstants.defaultSleepQuality,
        ),
      );
      start = end;
    }
    return remaining;
  }

  /// Applies a workout — a list of [FatigueInput]s — on top of existing
  /// muscle states. Returns a map of `muscleGroupId → updated fatigueScore`.
  ///
  /// For each input the existing fatigue is first decayed up to [now], then
  /// the new stimulus is added. Multiple inputs targeting the same muscle
  /// accumulate without re-decaying between sets.
  static Map<String, double> applyWorkout({
    required List<FatigueInput> inputs,
    required List<MuscleState> currentStates,
    required DateTime now,
    Map<DateTime, int> sleepQualityByDay = const {},
  }) {
    final byGroup = {for (final s in currentStates) s.muscleGroupId: s};
    final result = <String, double>{};

    for (final input in inputs) {
      var fatigue = result[input.muscleGroupId] ??
          _decayedFromState(
            byGroup[input.muscleGroupId],
            now,
            sleepQualityByDay,
          );
      fatigue += calculateFatigueStimulus(input);
      result[input.muscleGroupId] = fatigue.clamp(0.0, 100.0);
    }

    return result;
  }

  /// Refreshes every muscle state by applying time-based decay only.
  /// Call on app open so the dashboard reflects current readiness.
  static List<MuscleState> refreshAllStates({
    required List<MuscleState> states,
    required DateTime now,
    int sleepQuality = 7,
  }) {
    return states.map((state) {
      final decayed = calculateDecayedFatigue(
        RecoveryInput(
          currentFatigue: state.fatigueScore,
          lastUpdated: state.lastUpdated,
          now: now,
          sleepQuality: sleepQuality,
        ),
      );
      return MuscleState(
        muscleGroupId: state.muscleGroupId,
        fatigueScore: decayed,
        lastUpdated: now,
        status: statusForScore(decayed),
      );
    }).toList();
  }

  /// Maps a fatigue score to a [RecoveryStatus] using configured thresholds.
  static RecoveryStatus statusForScore(double fatigueScore) {
    if (fatigueScore >= SraConstants.fatiguedThreshold) {
      return RecoveryStatus.fatigued;
    }
    if (fatigueScore >= SraConstants.moderateThreshold) {
      return RecoveryStatus.moderate;
    }
    return RecoveryStatus.ready;
  }

  /// Estimates how long until [fatigueScore] decays below
  /// [SraConstants.moderateThreshold], assuming default sleep quality and no
  /// further training. Returns [Duration.zero] when already below it.
  static Duration timeUntilReady(double fatigueScore) {
    if (fatigueScore < SraConstants.moderateThreshold) return Duration.zero;
    final halfLives =
        math.log(fatigueScore / SraConstants.moderateThreshold) / math.ln2;
    final hours = halfLives * SraConstants.baseFatigueHalfLifeHours;
    return Duration(minutes: (hours * 60).ceil());
  }

  static double _decayedFromState(
    MuscleState? state,
    DateTime now,
    Map<DateTime, int> sleepQualityByDay,
  ) {
    if (state == null) return 0;
    return decayAcrossDays(
      fatigue: state.fatigueScore,
      from: state.lastUpdated,
      to: now,
      sleepQualityByDay: sleepQualityByDay,
    );
  }

  static double _lerp(double a, double b, double t) => a + (b - a) * t;
}
