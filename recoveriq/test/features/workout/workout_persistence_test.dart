import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:isar/isar.dart';
import 'package:recoveriq/features/recovery/data/models/daily_check_in_model.dart';
import 'package:recoveriq/features/recovery/data/models/muscle_state_model.dart';
import 'package:recoveriq/features/recovery/data/repositories/check_in_repository_impl.dart';
import 'package:recoveriq/features/recovery/data/repositories/recovery_repository_impl.dart';
import 'package:recoveriq/features/recovery/domain/entities/daily_check_in.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';
import 'package:recoveriq/features/recovery/domain/usecases/rebuild_recovery_usecase.dart';
import 'package:recoveriq/features/recovery/domain/usecases/save_check_in_usecase.dart';
import 'package:recoveriq/features/workout/data/models/workout_model.dart';
import 'package:recoveriq/features/workout/data/repositories/workout_repository_impl.dart';
import 'package:recoveriq/features/workout/domain/entities/exercise_set.dart';
import 'package:recoveriq/features/workout/domain/entities/workout.dart';
import 'package:recoveriq/features/workout/domain/usecases/delete_workout_usecase.dart';
import 'package:recoveriq/features/workout/domain/usecases/log_workout_usecase.dart';

void main() {
  late Directory tempDir;

  setUpAll(() async {
    await Isar.initializeIsarCore(download: true);
  });

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('isar_persistence_');
  });

  tearDown(() async {
    await tempDir.delete(recursive: true);
  });

  Future<Isar> openDb() => Isar.open(
        [WorkoutModelSchema, MuscleStateModelSchema, DailyCheckInModelSchema],
        directory: tempDir.path,
      );

  test('logged workout survives closing and reopening the database', () async {
    var isar = await openDb();
    final useCase = LogWorkoutUseCase(
      WorkoutRepositoryImpl(isar),
      RebuildRecoveryUseCase(
        RecoveryRepositoryImpl(isar),
        CheckInRepositoryImpl(isar),
      ),
    );

    await useCase.execute(
      Workout(
        id: 'persist-1',
        performedAt: DateTime(2026, 7, 6, 18, 30),
        sets: const [
          ExerciseSet(
            exerciseId: 'bench_press',
            muscleGroupId: 'chest',
            sets: 3,
            reps: 10,
            weightKg: 60,
            rpe: 7,
          ),
        ],
      ),
    );
    await isar.close();

    // Simulate app restart.
    isar = await openDb();
    final workouts = await WorkoutRepositoryImpl(isar).getAll();
    final states =
        await RecoveryRepositoryImpl(isar).getAllMuscleStates();
    await isar.close();

    expect(workouts, hasLength(1));
    expect(workouts.first.id, 'persist-1');
    expect(workouts.first.sets.first.exerciseId, 'bench_press');
    expect(
      states.map((s) => s.muscleGroupId).toSet(),
      {'chest', 'front_delts', 'triceps'},
    );
  });

  group('recovery follows workout history', () {
    late Isar isar;
    late LogWorkoutUseCase logWorkout;
    late DeleteWorkoutUseCase deleteWorkout;
    late SaveCheckInUseCase saveCheckIn;

    setUp(() async {
      isar = await openDb();
      final workouts = WorkoutRepositoryImpl(isar);
      final recovery = RecoveryRepositoryImpl(isar);
      final rebuildRecovery = RebuildRecoveryUseCase(
        recovery,
        CheckInRepositoryImpl(isar),
      );
      logWorkout = LogWorkoutUseCase(workouts, rebuildRecovery);
      deleteWorkout = DeleteWorkoutUseCase(workouts, rebuildRecovery);
      saveCheckIn = SaveCheckInUseCase(
        CheckInRepositoryImpl(isar),
        workouts,
        rebuildRecovery,
      );
    });

    // Runs before the outer tearDown removes the directory.
    tearDown(() => isar.close());

    Workout workout(
      String id,
      DateTime performedAt, {
      String exerciseId = 'bench_press',
      String muscleGroupId = 'chest',
      int entries = 1,
    }) => Workout(
      id: id,
      performedAt: performedAt,
      sets: [
        for (var i = 0; i < entries; i++)
          ExerciseSet(
            exerciseId: exerciseId,
            muscleGroupId: muscleGroupId,
            sets: 3,
            reps: 10,
            weightKg: 100,
            rpe: 9,
          ),
      ],
    );

    Future<Map<String, MuscleState>> storedStates() async => {
      for (final state
          in await RecoveryRepositoryImpl(isar).getAllMuscleStates())
        state.muscleGroupId: state,
    };

    void expectSameStates(
      Map<String, MuscleState> actual,
      Map<String, MuscleState> expected,
    ) {
      expect(actual.keys.toSet(), expected.keys.toSet());
      for (final MapEntry(key: id, value: state) in expected.entries) {
        expect(
          actual[id]!.fatigueScore,
          closeTo(state.fatigueScore, 0.001),
          reason: id,
        );
        expect(actual[id]!.lastUpdated, state.lastUpdated, reason: id);
      }
    }

    test('logging order does not matter for past-dated workouts', () async {
      final older = workout('older', DateTime(2026, 7, 1, 18));
      final newer = workout('newer', DateTime(2026, 7, 3, 18), entries: 6);

      await logWorkout.execute(older);
      await logWorkout.execute(newer);
      final inDateOrder = await storedStates();
      await deleteWorkout.execute('older');
      await deleteWorkout.execute('newer');

      await logWorkout.execute(newer);
      await logWorkout.execute(older);

      expectSameStates(await storedStates(), inDateOrder);
    });

    test('deleting the latest restores the state from before it', () async {
      await logWorkout.execute(workout('first', DateTime(2026, 7, 1, 18)));
      final before = await storedStates();
      await logWorkout.execute(workout('mistake', DateTime(2026, 7, 3, 18)));

      await deleteWorkout.execute('mistake');

      expectSameStates(await storedStates(), before);
      expect(
        (await WorkoutRepositoryImpl(isar).getAll()).map((w) => w.id),
        ['first'],
      );
    });

    test('deleting an older one leaves only the later fatigue', () async {
      await logWorkout.execute(workout('later', DateTime(2026, 7, 3, 18)));
      final laterOnly = await storedStates();
      await deleteWorkout.execute('later');

      await logWorkout.execute(workout('older', DateTime(2026, 7, 1, 18)));
      await logWorkout.execute(workout('later', DateTime(2026, 7, 3, 18)));
      await deleteWorkout.execute('older');

      expectSameStates(await storedStates(), laterOnly);
    });

    test('deleting works when fatigue had hit the 100 limit', () async {
      await logWorkout.execute(workout('first', DateTime(2026, 7, 1, 18)));
      final before = await storedStates();
      await logWorkout.execute(
        workout('huge', DateTime(2026, 7, 1, 19), entries: 12),
      );
      expect((await storedStates())['chest']!.fatigueScore, 100);

      await deleteWorkout.execute('huge');

      expectSameStates(await storedStates(), before);
    });

    test('deleting clears muscles that no remaining workout trains', () async {
      await logWorkout.execute(workout('chest', DateTime(2026, 7, 1, 18)));
      await logWorkout.execute(
        workout(
          'calves',
          DateTime(2026, 7, 2, 18),
          exerciseId: 'not_in_catalog',
          muscleGroupId: 'calves',
        ),
      );

      await deleteWorkout.execute('chest');
      expect((await storedStates()).keys, ['calves']);

      await deleteWorkout.execute('calves');
      expect(await storedStates(), isEmpty);
    });

    test('a day keeps one check-in, and saving again replaces it', () async {
      final first = DailyCheckIn(
        day: DateTime(2026, 7, 2),
        sleepQuality: 4,
        soreness: const {'chest': 2},
      );
      await saveCheckIn.execute(first);
      await saveCheckIn.execute(first.copyWith(day: DateTime(2026, 7, 3)));
      final edited = first.copyWith(
        sleepQuality: 9,
        soreness: const {'quads': 5, 'abs': 1},
      );
      await saveCheckIn.execute(edited);

      expect(await CheckInRepositoryImpl(isar).getAll(), [
        edited,
        first.copyWith(day: DateTime(2026, 7, 3)),
      ]);
    });

    test('check-ins give the same result before or after a workout', () async {
      final badNight = DailyCheckIn(day: DateTime(2026, 7, 2), sleepQuality: 1);
      await logWorkout.execute(workout('first', DateTime(2026, 7, 1, 18)));
      await logWorkout.execute(workout('second', DateTime(2026, 7, 3, 18)));
      final averageSleep = await storedStates();

      await saveCheckIn.execute(badNight);
      final checkedInLast = await storedStates();
      expect(
        checkedInLast['chest']!.fatigueScore,
        greaterThan(averageSleep['chest']!.fatigueScore),
      );

      await deleteWorkout.execute('second');
      await logWorkout.execute(workout('second', DateTime(2026, 7, 3, 18)));
      expectSameStates(await storedStates(), checkedInLast);
    });

    test('deleting an unknown id changes nothing', () async {
      await logWorkout.execute(workout('first', DateTime(2026, 7, 1, 18)));
      final before = await storedStates();

      await deleteWorkout.execute('missing');

      expectSameStates(await storedStates(), before);
    });
  });
}
