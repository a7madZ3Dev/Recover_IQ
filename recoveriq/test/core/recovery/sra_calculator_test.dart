import 'package:flutter_test/flutter_test.dart';
import 'package:recoveriq/core/recovery/models/fatigue_input.dart';
import 'package:recoveriq/core/recovery/models/recovery_input.dart';
import 'package:recoveriq/core/recovery/sra_calculator.dart';
import 'package:recoveriq/core/recovery/sra_constants.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_status.dart';

void main() {
  group('calculateFatigueStimulus', () {
    test('high RPE high volume → near maxFatiguePerSet', () {
      final result = SraCalculator.calculateFatigueStimulus(
        const FatigueInput(
          muscleGroupId: 'chest',
          sets: 5,
          reps: 10,
          weightKg: 100,
          rpe: 10,
        ),
      );
      expect(result, SraConstants.maxFatiguePerSet);
    });

    test('low RPE low volume → near minFatiguePerSet', () {
      final result = SraCalculator.calculateFatigueStimulus(
        const FatigueInput(
          muscleGroupId: 'chest',
          sets: 1,
          reps: 1,
          weightKg: 5,
          rpe: 1,
        ),
      );
      expect(result, SraConstants.minFatiguePerSet);
    });

    test('result is always clamped between min and max', () {
      final result = SraCalculator.calculateFatigueStimulus(
        const FatigueInput(
          muscleGroupId: 'chest',
          sets: 3,
          reps: 8,
          weightKg: 50,
          rpe: 7,
        ),
      );
      expect(result, greaterThanOrEqualTo(SraConstants.minFatiguePerSet));
      expect(result, lessThanOrEqualTo(SraConstants.maxFatiguePerSet));
    });
  });

  group('calculateDecayedFatigue', () {
    final base = DateTime(2026, 4, 19, 12);

    test('after 0 hours → fatigue unchanged (no soreness, avg sleep)', () {
      final result = SraCalculator.calculateDecayedFatigue(
        RecoveryInput(currentFatigue: 50, lastUpdated: base, now: base),
      );
      expect(result, closeTo(50, 0.01));
    });

    test('after 48 hours → fatigue roughly halved (base half-life)', () {
      final result = SraCalculator.calculateDecayedFatigue(
        RecoveryInput(
          currentFatigue: 50,
          lastUpdated: base,
          now: base.add(const Duration(hours: 48)),
        ),
      );
      expect(result, closeTo(25, 0.5));
    });

    test('after 48 hours with poor sleep → less than half recovered', () {
      // poor sleep slows recovery → MORE residual fatigue than baseline
      final result = SraCalculator.calculateDecayedFatigue(
        RecoveryInput(
          currentFatigue: 50,
          lastUpdated: base,
          now: base.add(const Duration(hours: 48)),
          sleepQuality: 1,
        ),
      );
      expect(result, greaterThan(25));
    });

    test('after 48 hours with great sleep → more than half recovered', () {
      // great sleep speeds recovery → LESS residual fatigue than baseline
      final result = SraCalculator.calculateDecayedFatigue(
        RecoveryInput(
          currentFatigue: 50,
          lastUpdated: base,
          now: base.add(const Duration(hours: 48)),
          sleepQuality: 10,
        ),
      );
      expect(result, lessThan(25));
    });

    test('soreness=5 adds close to maxSorenessAddition', () {
      final result = SraCalculator.calculateDecayedFatigue(
        RecoveryInput(
          currentFatigue: 0,
          lastUpdated: base,
          now: base,
          sorenessOverride: 5,
        ),
      );
      expect(result, closeTo(SraConstants.maxSorenessAddition, 0.01));
    });

    test('result is always clamped between 0 and 100', () {
      final overflowing = SraCalculator.calculateDecayedFatigue(
        RecoveryInput(
          currentFatigue: 100,
          lastUpdated: base,
          now: base,
          sorenessOverride: 5,
        ),
      );
      expect(overflowing, lessThanOrEqualTo(100));

      final underflowing = SraCalculator.calculateDecayedFatigue(
        RecoveryInput(
          currentFatigue: 0,
          lastUpdated: base,
          now: base.add(const Duration(days: 30)),
        ),
      );
      expect(underflowing, greaterThanOrEqualTo(0));
    });
  });

  group('applyWorkout', () {
    final now = DateTime(2026, 4, 19, 12);

    test('muscle with no prior state starts from 0', () {
      final result = SraCalculator.applyWorkout(
        inputs: const [
          FatigueInput(
            muscleGroupId: 'chest',
            sets: 3,
            reps: 8,
            weightKg: 60,
            rpe: 8,
          ),
        ],
        currentStates: const [],
        now: now,
      );
      expect(result.containsKey('chest'), isTrue);
      expect(result['chest'], greaterThan(0));
      expect(result['chest'], lessThanOrEqualTo(SraConstants.maxFatiguePerSet));
    });

    test('muscle with existing fatigue gets decayed then stimulus added', () {
      final stimulus = SraCalculator.calculateFatigueStimulus(
        const FatigueInput(
          muscleGroupId: 'chest',
          sets: 3,
          reps: 8,
          weightKg: 60,
          rpe: 8,
        ),
      );
      final twoDaysAgo = now.subtract(const Duration(hours: 48));
      final result = SraCalculator.applyWorkout(
        inputs: const [
          FatigueInput(
            muscleGroupId: 'chest',
            sets: 3,
            reps: 8,
            weightKg: 60,
            rpe: 8,
          ),
        ],
        currentStates: [
          MuscleState(
            muscleGroupId: 'chest',
            fatigueScore: 50,
            lastUpdated: twoDaysAgo,
            status: RecoveryStatus.moderate,
          ),
        ],
        now: now,
      );
      // ~25 (50 decayed by half) + stimulus, clamped to 100
      expect(result['chest'], closeTo(25 + stimulus, 0.5));
    });

    test('two sets on same muscle group both contribute', () {
      final single = SraCalculator.applyWorkout(
        inputs: const [
          FatigueInput(
            muscleGroupId: 'chest',
            sets: 1,
            reps: 5,
            weightKg: 40,
            rpe: 6,
          ),
        ],
        currentStates: const [],
        now: now,
      );
      final double_ = SraCalculator.applyWorkout(
        inputs: const [
          FatigueInput(
            muscleGroupId: 'chest',
            sets: 1,
            reps: 5,
            weightKg: 40,
            rpe: 6,
          ),
          FatigueInput(
            muscleGroupId: 'chest',
            sets: 1,
            reps: 5,
            weightKg: 40,
            rpe: 6,
          ),
        ],
        currentStates: const [],
        now: now,
      );
      expect(double_['chest'], greaterThan(single['chest']!));
    });
  });

  group('refreshAllStates', () {
    final now = DateTime(2026, 4, 19, 12);

    test('all muscle states are updated to now', () {
      final states = [
        MuscleState(
          muscleGroupId: 'chest',
          fatigueScore: 60,
          lastUpdated: now.subtract(const Duration(hours: 48)),
          status: RecoveryStatus.moderate,
        ),
        MuscleState(
          muscleGroupId: 'quads',
          fatigueScore: 40,
          lastUpdated: now.subtract(const Duration(hours: 48)),
          status: RecoveryStatus.moderate,
        ),
      ];
      final refreshed = SraCalculator.refreshAllStates(
        states: states,
        now: now,
      );
      expect(refreshed.length, 2);
      for (final s in refreshed) {
        expect(s.lastUpdated, now);
        expect(s.fatigueScore, lessThan(60));
      }
    });

    test('a fully recovered muscle stays at 0', () {
      final states = [
        MuscleState(
          muscleGroupId: 'chest',
          fatigueScore: 0,
          lastUpdated: now.subtract(const Duration(hours: 48)),
          status: RecoveryStatus.ready,
        ),
      ];
      final refreshed = SraCalculator.refreshAllStates(
        states: states,
        now: now,
      );
      expect(refreshed.first.fatigueScore, 0);
      expect(refreshed.first.status, RecoveryStatus.ready);
    });
  });
}
