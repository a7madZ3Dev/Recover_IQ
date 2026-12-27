import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recoveriq/app.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';
import 'package:recoveriq/features/recovery/domain/repositories/recovery_repository.dart';
import 'package:recoveriq/features/recovery/presentation/providers/recovery_providers.dart';
import 'package:recoveriq/features/recovery/presentation/widgets/recovery_summary_card.dart';
import 'package:recoveriq/features/workout/domain/entities/workout.dart';
import 'package:recoveriq/features/workout/domain/repositories/workout_repository.dart';
import 'package:recoveriq/features/workout/presentation/providers/workout_providers.dart';
import 'package:recoveriq/features/workout/presentation/widgets/workout_card.dart';
import 'package:recoveriq/shared/widgets/empty_state.dart';

import '../../helpers/fake_check_in_repository.dart';

class _InMemoryWorkoutRepository implements WorkoutRepository {
  final _workouts = <String, Workout>{};
  final _controller = StreamController<List<Workout>>.broadcast();

  List<Workout> get _all => _workouts.values.toList();

  @override
  Future<List<Workout>> getAll() async => _all;

  @override
  Future<Workout?> getById(String id) async => _workouts[id];

  @override
  Future<void> save(Workout workout) async {
    _workouts[workout.id] = workout;
    _controller.add(_all);
  }

  @override
  Future<void> delete(String id) async {
    _workouts.remove(id);
    _controller.add(_all);
  }

  @override
  Stream<List<Workout>> watchAll() async* {
    yield _all;
    yield* _controller.stream;
  }
}

class _InMemoryRecoveryRepository implements RecoveryRepository {
  final _states = <String, MuscleState>{};
  final _controller = StreamController<List<MuscleState>>.broadcast();

  @override
  Future<List<MuscleState>> getAllMuscleStates() async =>
      _states.values.toList();

  @override
  Future<MuscleState?> getMuscleState(String muscleGroupId) async =>
      _states[muscleGroupId];

  @override
  Future<void> saveMuscleState(MuscleState state) async {
    _states[state.muscleGroupId] = state;
    _controller.add(_states.values.toList());
  }

  @override
  Future<void> replaceAllMuscleStates(List<MuscleState> states) async {
    _states
      ..clear()
      ..addAll({for (final state in states) state.muscleGroupId: state});
    _controller.add(_states.values.toList());
  }

  @override
  Stream<List<MuscleState>> watchAllMuscleStates() async* {
    yield _states.values.toList();
    yield* _controller.stream;
  }
}

void main() {
  testWidgets('log workout flow: empty state → add bench press → card shown',
      (tester) async {
    final workoutRepository = _InMemoryWorkoutRepository();
    final recoveryRepository = _InMemoryRecoveryRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          workoutRepositoryProvider.overrideWithValue(workoutRepository),
          recoveryRepositoryProvider.overrideWithValue(recoveryRepository),
          checkInRepositoryProvider.overrideWithValue(FakeCheckInRepository()),
        ],
        child: const RecoverIQApp(),
      ),
    );
    await tester.pumpAndSettle();

    // a. Workouts tab shows EmptyState.
    await tester.tap(find.byIcon(Icons.fitness_center_rounded));
    await tester.pumpAndSettle();
    expect(find.byType(EmptyState), findsOneWidget);

    // b. FAB opens the Log Workout screen.
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.text('Log Workout'), findsOneWidget);

    // c. Add Exercise → pick Bench Press → defaults → Add.
    await tester.tap(find.text('Add Exercise'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bench Press'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.text('Bench Press'), findsOneWidget);
    expect(find.text('3 × 10 @ 20 kg'), findsOneWidget);

    // d. Save → returns to list, card appears with today's date + volume.
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.byType(WorkoutCard), findsOneWidget);
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('3 sets · 600 kg'), findsOneWidget);

    // Recovery state was updated: chest + secondaries.
    final states = await recoveryRepository.getAllMuscleStates();
    expect(
      states.map((s) => s.muscleGroupId).toSet(),
      {'chest', 'front_delts', 'triceps'},
    );

    // e. The dashboard now shows recovery instead of its empty state.
    await tester.tap(find.byIcon(Icons.dashboard_rounded));
    await tester.pumpAndSettle();
    expect(find.byType(EmptyState), findsNothing);
    expect(find.byType(RecoverySummaryCard), findsOneWidget);
  });

  testWidgets('deleting the only workout also clears its fatigue', (
    tester,
  ) async {
    final workoutRepository = _InMemoryWorkoutRepository();
    final recoveryRepository = _InMemoryRecoveryRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          workoutRepositoryProvider.overrideWithValue(workoutRepository),
          recoveryRepositoryProvider.overrideWithValue(recoveryRepository),
          checkInRepositoryProvider.overrideWithValue(FakeCheckInRepository()),
        ],
        child: const RecoverIQApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Log bench press with the default sets.
    await tester.tap(find.byIcon(Icons.fitness_center_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add Exercise'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bench Press'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(await recoveryRepository.getAllMuscleStates(), hasLength(3));

    // Cancelling keeps both the workout and its fatigue.
    await tester.longPress(find.byType(WorkoutCard));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.byType(WorkoutCard), findsOneWidget);
    expect(await recoveryRepository.getAllMuscleStates(), hasLength(3));

    // Confirming removes both.
    await tester.longPress(find.byType(WorkoutCard));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.byType(WorkoutCard), findsNothing);
    expect(await recoveryRepository.getAllMuscleStates(), isEmpty);

    await tester.tap(find.byIcon(Icons.dashboard_rounded));
    await tester.pumpAndSettle();
    expect(find.text('No recovery data yet'), findsOneWidget);
  });

  testWidgets('closing with unsaved sets asks to discard', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          workoutRepositoryProvider
              .overrideWithValue(_InMemoryWorkoutRepository()),
          recoveryRepositoryProvider
              .overrideWithValue(_InMemoryRecoveryRepository()),
          checkInRepositoryProvider.overrideWithValue(FakeCheckInRepository()),
        ],
        child: const RecoverIQApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.byIcon(Icons.fitness_center_rounded),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    // Add a set, then try to close.
    await tester.tap(find.text('Add Exercise'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bench Press'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.text('Discard workout?'), findsOneWidget);

    // Keep Editing stays on the form with the draft intact.
    await tester.tap(find.text('Keep Editing'));
    await tester.pumpAndSettle();
    expect(find.text('Bench Press'), findsOneWidget);

    // Discard returns to the list and clears the draft.
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.byType(EmptyState), findsOneWidget);

    // Reopening shows a clean form.
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.text('Bench Press'), findsNothing);

    // With an empty draft, close pops without asking.
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.byType(EmptyState), findsOneWidget);
  });
}
