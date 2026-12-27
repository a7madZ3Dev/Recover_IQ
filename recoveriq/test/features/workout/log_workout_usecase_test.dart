import 'package:flutter_test/flutter_test.dart';
import 'package:recoveriq/core/recovery/models/fatigue_input.dart';
import 'package:recoveriq/core/recovery/sra_calculator.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';
import 'package:recoveriq/features/recovery/domain/repositories/recovery_repository.dart';
import 'package:recoveriq/features/recovery/domain/usecases/rebuild_recovery_usecase.dart';
import 'package:recoveriq/features/workout/domain/entities/exercise_set.dart';
import 'package:recoveriq/features/workout/domain/entities/workout.dart';
import 'package:recoveriq/features/workout/domain/repositories/workout_repository.dart';
import 'package:recoveriq/features/workout/domain/usecases/log_workout_usecase.dart';

import '../../helpers/fake_check_in_repository.dart';

class _FakeWorkoutRepository implements WorkoutRepository {
  final saved = <Workout>[];

  @override
  Future<void> save(Workout workout) async => saved.add(workout);

  @override
  Future<void> delete(String id) async {}

  @override
  Future<List<Workout>> getAll() async => saved;

  @override
  Future<Workout?> getById(String id) async => null;

  @override
  Stream<List<Workout>> watchAll() => Stream.value(saved);
}

class _FakeRecoveryRepository implements RecoveryRepository {
  final states = <String, MuscleState>{};

  @override
  Future<List<MuscleState>> getAllMuscleStates() async =>
      states.values.toList();

  @override
  Future<MuscleState?> getMuscleState(String muscleGroupId) async =>
      states[muscleGroupId];

  @override
  Future<void> saveMuscleState(MuscleState state) async =>
      states[state.muscleGroupId] = state;

  @override
  Future<void> replaceAllMuscleStates(List<MuscleState> newStates) async {
    states
      ..clear()
      ..addAll({for (final state in newStates) state.muscleGroupId: state});
  }

  @override
  Stream<List<MuscleState>> watchAllMuscleStates() =>
      Stream.value(states.values.toList());
}

void main() {
  late _FakeWorkoutRepository workoutRepository;
  late _FakeRecoveryRepository recoveryRepository;
  late LogWorkoutUseCase useCase;

  setUp(() {
    workoutRepository = _FakeWorkoutRepository();
    recoveryRepository = _FakeRecoveryRepository();
    useCase = LogWorkoutUseCase(
      workoutRepository,
      RebuildRecoveryUseCase(recoveryRepository, FakeCheckInRepository()),
    );
  });

  Workout benchPressWorkout(DateTime performedAt) => Workout(
        id: 'w1',
        performedAt: performedAt,
        sets: const [
          ExerciseSet(
            exerciseId: 'bench_press',
            muscleGroupId: 'chest',
            sets: 3,
            reps: 10,
            weightKg: 100,
            rpe: 8,
          ),
        ],
      );

  test('persists the workout', () async {
    await useCase.execute(benchPressWorkout(DateTime(2026, 7, 6)));
    expect(workoutRepository.saved, hasLength(1));
    expect(workoutRepository.saved.first.id, 'w1');
  });

  test('primary muscle receives the full stimulus', () async {
    final performedAt = DateTime(2026, 7, 6);
    await useCase.execute(benchPressWorkout(performedAt));

    final expected = SraCalculator.calculateFatigueStimulus(
      const FatigueInput(
        muscleGroupId: 'chest',
        sets: 3,
        reps: 10,
        weightKg: 100,
        rpe: 8,
      ),
    );
    expect(
      recoveryRepository.states['chest']!.fatigueScore,
      closeTo(expected, 0.001),
    );
  });

  test('secondary muscles receive the stimulus at half weight', () async {
    final performedAt = DateTime(2026, 7, 6);
    await useCase.execute(benchPressWorkout(performedAt));

    final expected = SraCalculator.calculateFatigueStimulus(
      const FatigueInput(
        muscleGroupId: 'front_delts',
        sets: 3,
        reps: 10,
        weightKg: 50,
        rpe: 8,
      ),
    );
    for (final secondary in ['front_delts', 'triceps']) {
      expect(
        recoveryRepository.states[secondary]!.fatigueScore,
        closeTo(expected, 0.001),
        reason: secondary,
      );
    }
  });

  test('untouched muscles are not written', () async {
    await useCase.execute(benchPressWorkout(DateTime(2026, 7, 6)));
    expect(recoveryRepository.states.containsKey('quads'), isFalse);
    expect(recoveryRepository.states, hasLength(3));
  });
}
