import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:recoveriq/core/constants/app_strings.dart';
import 'package:recoveriq/core/constants/muscle_groups.dart';
import 'package:recoveriq/core/recovery/models/recovery_input.dart';
import 'package:recoveriq/core/recovery/sra_calculator.dart';
import 'package:recoveriq/core/recovery/sra_constants.dart';
import 'package:recoveriq/features/recovery/domain/entities/daily_check_in.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_status.dart';
import 'package:recoveriq/features/recovery/domain/usecases/summarize_recovery_usecase.dart';

void main() {
  const useCase = SummarizeRecoveryUseCase();
  final trainedAt = DateTime(2026, 7, 6, 18);

  MuscleState stateOf(String id, double fatigue) => MuscleState(
    muscleGroupId: id,
    fatigueScore: fatigue,
    lastUpdated: trainedAt,
    status: SraCalculator.statusForScore(fatigue),
  );

  group('SummarizeRecoveryUseCase', () {
    test('no stored states → everything ready, nothing tracked', () {
      final summary = useCase.execute(states: [], now: trainedAt);

      expect(summary.hasTrackedMuscles, isFalse);
      expect(summary.overallPercent, 100);
      expect(summary.recovering, isEmpty);
      expect(summary.ready.map((m) => m.muscleGroupId), kMuscleGroups);
    });

    test('splits muscles by status and counts them', () {
      final summary = useCase.execute(
        states: [
          stateOf('chest', 80),
          stateOf('triceps', 45),
          stateOf('quads', 10),
        ],
        now: trainedAt,
      );

      expect(summary.hasTrackedMuscles, isTrue);
      expect(summary.muscleCount, kMuscleGroups.length);
      expect(summary.ready, hasLength(13));
      expect(summary.moderateCount, 1);
      expect(summary.fatiguedCount, 1);
      // Total fatigue 135 over 15 muscles = 9 average.
      expect(summary.overallPercent, 91);
      expect(
        summary.ready
            .singleWhere((m) => m.muscleGroupId == 'quads')
            .recoveryPercent,
        90,
      );
    });

    test('recovering muscles are ordered soonest-ready first', () {
      final summary = useCase.execute(
        states: [
          stateOf('chest', 90),
          stateOf('biceps', 35),
          stateOf('lats', 60),
        ],
        now: trainedAt,
      );

      expect(
        summary.recovering.map((m) => m.muscleGroupId),
        ['biceps', 'lats', 'chest'],
      );
    });

    test('applies decay between the workout and now', () {
      final summary = useCase.execute(
        states: [stateOf('chest', 80)],
        now: trainedAt.add(const Duration(hours: 48)),
      );

      final chest = summary.recovering.single;
      expect(chest.recoveryPercent, 60);
      expect(chest.status, RecoveryStatus.moderate);
    });

    test("today's soreness adds fatigue, even to untrained muscles", () {
      final summary = useCase.execute(
        states: [stateOf('chest', 20)],
        now: trainedAt,
        checkIns: [
          DailyCheckIn(
            day: trainedAt.startOfDay,
            sleepQuality: 7,
            soreness: const {'chest': 5, 'calves': 1},
          ),
        ],
      );

      final chest = summary.recovering.single;
      expect(chest.muscleGroupId, 'chest');
      expect(chest.recoveryPercent, 65);
      expect(
        summary.ready
            .singleWhere((m) => m.muscleGroupId == 'calves')
            .recoveryPercent,
        97,
      );
    });

    test('soreness from an earlier day no longer counts', () {
      final summary = useCase.execute(
        states: [stateOf('chest', 0)],
        now: trainedAt.add(const Duration(days: 1)),
        checkIns: [
          DailyCheckIn(
            day: trainedAt.startOfDay,
            sleepQuality: 7,
            soreness: const {'chest': 5},
          ),
        ],
      );

      expect(summary.overallPercent, 100);
    });

    test('ignores states for unknown muscle groups', () {
      final summary = useCase.execute(
        states: [stateOf('', 80)],
        now: trainedAt,
      );

      expect(summary.hasTrackedMuscles, isFalse);
      expect(summary.overallPercent, 100);
    });
  });

  group('SraCalculator.decayAcrossDays', () {
    double decay(DateTime to, [Map<DateTime, int> sleep = const {}]) =>
        SraCalculator.decayAcrossDays(
          fatigue: 80,
          from: trainedAt,
          to: to,
          sleepQualityByDay: sleep,
        );

    test('matches plain decay when no day has a check-in', () {
      expect(
        decay(trainedAt.add(const Duration(hours: 96))),
        closeTo(20, 0.001),
      );
    });

    test('a bad night slows only its own day', () {
      final badDay = DateTime(2026, 7, 7);
      final before = DateTime(2026, 7, 6, 23);
      final after = DateTime(2026, 7, 8, 12);

      expect(decay(before, {badDay: 1}), decay(before));
      // 6 h normal, 24 h at 0.6 speed, 12 h normal = 32.4 effective hours.
      expect(
        decay(after, {badDay: 1}),
        closeTo(80 * math.pow(0.5, 32.4 / 48), 0.001),
      );
    });

    test('leaves fatigue unchanged when no time has passed', () {
      expect(decay(trainedAt), 80);
      expect(decay(trainedAt.subtract(const Duration(hours: 5))), 80);
    });
  });

  group('SraCalculator.timeUntilReady', () {
    test('is zero below the moderate threshold', () {
      expect(SraCalculator.timeUntilReady(0), Duration.zero);
      expect(SraCalculator.timeUntilReady(29.9), Duration.zero);
    });

    test('is one half-life when fatigue is twice the threshold', () {
      expect(
        SraCalculator.timeUntilReady(60),
        const Duration(hours: 48),
      );
    });

    test('agrees with the decay formula', () {
      for (final fatigue in [31.0, 50.0, 70.0, 100.0]) {
        final decayed = SraCalculator.calculateDecayedFatigue(
          RecoveryInput(
            currentFatigue: fatigue,
            lastUpdated: trainedAt,
            now: trainedAt.add(SraCalculator.timeUntilReady(fatigue)),
          ),
        );
        expect(
          decayed,
          closeTo(SraConstants.moderateThreshold, 0.05),
          reason: 'starting fatigue $fatigue',
        );
      }
    });
  });

  test('AppStrings.readyIn switches from hours to days after two days', () {
    expect(AppStrings.readyIn(Duration.zero), 'Ready within an hour');
    expect(
      AppStrings.readyIn(const Duration(minutes: 60)),
      'Ready within an hour',
    );
    expect(
      AppStrings.readyIn(const Duration(minutes: 61)),
      'Ready in about 2 hours',
    );
    expect(
      AppStrings.readyIn(const Duration(hours: 48)),
      'Ready in about 48 hours',
    );
    expect(
      AppStrings.readyIn(const Duration(hours: 49)),
      'Ready in about 2 days',
    );
    expect(
      AppStrings.readyIn(const Duration(hours: 84)),
      'Ready in about 4 days',
    );
  });
}
