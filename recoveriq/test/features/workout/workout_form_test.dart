import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:recoveriq/features/workout/domain/entities/workout.dart';
import 'package:recoveriq/features/workout/domain/usecases/log_workout_usecase.dart';
import 'package:recoveriq/features/workout/presentation/providers/workout_form_provider.dart';
import 'package:recoveriq/features/workout/presentation/providers/workout_form_state.dart';
import 'package:recoveriq/features/workout/presentation/providers/workout_providers.dart';
import 'package:recoveriq/features/workout/presentation/screens/log_workout_screen.dart';

class _PendingLogWorkoutUseCase implements LogWorkoutUseCase {
  final completer = Completer<void>();

  @override
  Future<void> execute(Workout workout) => completer.future;
}

void main() {
  Future<ProviderContainer> pumpApp(WidgetTester tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => Scaffold(
            body: TextButton(
              onPressed: () => context.push('/new'),
              child: const Text('open'),
            ),
          ),
        ),
        GoRoute(
          path: '/new',
          builder: (context, state) => const LogWorkoutScreen(),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    return container;
  }

  Future<void> openForm(WidgetTester tester) async {
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  String label(DateTime date) => DateFormat('EEE, MMM d').format(date);

  testWidgets('reopening the form resets the date to now', (tester) async {
    final container = await pumpApp(tester);
    await openForm(tester);
    final oldDate = DateTime.now().subtract(const Duration(days: 3));
    container.read(workoutFormProvider.notifier).setPerformedAt(oldDate);
    await tester.pumpAndSettle();
    expect(find.text(label(oldDate)), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    final reopenedAt = DateTime.now();
    await openForm(tester);

    expect(find.text(label(oldDate)), findsNothing);
    expect(find.text(label(reopenedAt)), findsOneWidget);
    expect(
      container.read(workoutFormProvider).performedAt.isBefore(reopenedAt),
      isFalse,
    );
  });

  testWidgets('the chosen date survives adding an exercise', (tester) async {
    final container = await pumpApp(tester);
    await openForm(tester);
    final chosen = DateTime.now().subtract(const Duration(days: 3));
    container.read(workoutFormProvider.notifier).setPerformedAt(chosen);

    await tester.tap(find.text('Add Exercise'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bench Press'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text(label(chosen)), findsOneWidget);
    expect(find.text('Bench Press'), findsOneWidget);
  });

  testWidgets('closing with only notes asks before discarding them', (
    tester,
  ) async {
    await pumpApp(tester);
    await openForm(tester);
    await tester.enterText(find.byType(TextFormField), 'Felt strong');
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.text('Discard workout?'), findsOneWidget);

    await tester.tap(find.text('Keep Editing'));
    await tester.pumpAndSettle();
    expect(find.text('Felt strong'), findsOneWidget);
  });

  test('a save still finishes if the form closes meanwhile', () async {
    final useCase = _PendingLogWorkoutUseCase();
    final container = ProviderContainer(
      overrides: [logWorkoutUseCaseProvider.overrideWithValue(useCase)],
    );
    addTearDown(container.dispose);
    final subscription = container.listen(workoutFormProvider, (_, __) {});
    final notifier = container.read(workoutFormProvider.notifier)
      ..addSet(
        const DraftSet(
          exerciseId: 'bench_press',
          sets: 3,
          reps: 10,
          weightKg: 60,
          rpe: 7,
        ),
      );

    final saved = notifier.save();
    subscription.close();
    await container.pump();
    useCase.completer.complete();

    expect(await saved, isTrue);
  });
}
