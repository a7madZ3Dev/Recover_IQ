import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recoveriq/core/recovery/sra_calculator.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';
import 'package:recoveriq/features/recovery/domain/repositories/recovery_repository.dart';
import 'package:recoveriq/features/recovery/presentation/providers/current_time_provider.dart';
import 'package:recoveriq/features/recovery/presentation/providers/recovery_providers.dart';
import 'package:recoveriq/features/recovery/presentation/screens/dashboard_screen.dart';
import 'package:recoveriq/features/recovery/presentation/widgets/muscle_status_card.dart';
import 'package:recoveriq/features/recovery/presentation/widgets/ready_muscle_chip.dart';
import 'package:recoveriq/features/recovery/presentation/widgets/recovery_summary_card.dart';
import 'package:recoveriq/shared/theme/app_theme.dart';
import 'package:recoveriq/shared/widgets/empty_state.dart';

import '../../helpers/fake_check_in_repository.dart';

class _FakeRecoveryRepository implements RecoveryRepository {
  final controller = StreamController<List<MuscleState>>();
  int saveCount = 0;

  @override
  Future<List<MuscleState>> getAllMuscleStates() async => [];

  @override
  Future<MuscleState?> getMuscleState(String muscleGroupId) async => null;

  @override
  Future<void> saveMuscleState(MuscleState state) async => saveCount++;

  @override
  Future<void> replaceAllMuscleStates(List<MuscleState> states) async =>
      saveCount++;

  @override
  Stream<List<MuscleState>> watchAllMuscleStates() => controller.stream;
}

class _FakeClock extends CurrentTimeNotifier {
  _FakeClock(this._initial);

  final DateTime _initial;

  @override
  DateTime build() => _initial;

  void advance(Duration duration) => state = state.add(duration);
}

void main() {
  final trainedAt = DateTime(2026, 7, 6, 18);
  late _FakeRecoveryRepository repository;
  late _FakeClock clock;

  setUp(() {
    repository = _FakeRecoveryRepository();
    clock = _FakeClock(trainedAt);
  });

  MuscleState stateOf(String id, double fatigue) => MuscleState(
    muscleGroupId: id,
    fatigueScore: fatigue,
    lastUpdated: trainedAt,
    status: SraCalculator.statusForScore(fatigue),
  );

  Future<void> pumpDashboard(
    WidgetTester tester, {
    double textScale = 1,
  }) => tester.pumpWidget(
    ProviderScope(
      overrides: [
        recoveryRepositoryProvider.overrideWithValue(repository),
        checkInRepositoryProvider.overrideWithValue(FakeCheckInRepository()),
        currentTimeProvider.overrideWith(() => clock),
      ],
      child: MaterialApp(
        theme: AppTheme.dark,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: const DashboardScreen(),
      ),
    ),
  );

  Future<void> emit(WidgetTester tester, List<MuscleState> states) async {
    repository.controller.add(states);
    await tester.pumpAndSettle();
  }

  testWidgets('shows a spinner until the first states arrive', (tester) async {
    await pumpDashboard(tester);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.byType(RecoverySummaryCard), findsNothing);
  });

  testWidgets('shows an error message when loading fails', (tester) async {
    await pumpDashboard(tester);
    repository.controller.addError(Exception('db'));
    await tester.pumpAndSettle();
    expect(find.text('Something went wrong'), findsOneWidget);
  });

  testWidgets('shows the empty state before any workout', (tester) async {
    await pumpDashboard(tester);
    await emit(tester, []);
    expect(find.byType(EmptyState), findsOneWidget);
    expect(find.text('Log Workout'), findsOneWidget);
  });

  testWidgets('separates ready muscles from recovering ones', (tester) async {
    await pumpDashboard(tester);
    await emit(tester, [stateOf('chest', 80), stateOf('triceps', 60)]);

    expect(find.byType(ReadyMuscleChip), findsNWidgets(13));
    expect(find.byType(MuscleStatusCard), findsNWidgets(2));
    // Total fatigue 140 over 15 muscles.
    expect(find.text('91%'), findsOneWidget);

    final triceps = find.widgetWithText(MuscleStatusCard, 'Triceps');
    for (final text in ['40%', 'Moderate', 'Ready in about 48 hours']) {
      expect(
        find.descendant(of: triceps, matching: find.text(text)),
        findsOneWidget,
        reason: text,
      );
    }
  });

  testWidgets('a muscle becomes ready as time passes, without any writes', (
    tester,
  ) async {
    await pumpDashboard(tester);
    await emit(tester, [stateOf('chest', 60)]);
    expect(find.widgetWithText(MuscleStatusCard, 'Chest'), findsOneWidget);

    clock.advance(const Duration(hours: 49));
    await tester.pumpAndSettle();

    expect(find.byType(MuscleStatusCard), findsNothing);
    expect(find.text('Still recovering'), findsNothing);
    expect(find.widgetWithText(ReadyMuscleChip, 'Chest'), findsOneWidget);
    expect(repository.saveCount, 0);
  });

  testWidgets('fits a small phone with large text', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpDashboard(tester, textScale: 2);
    await emit(tester, [stateOf('lower_back', 100), stateOf('chest', 40)]);

    // Overflow would surface as an exception here.
    expect(tester.takeException(), isNull);
    expect(find.byType(MuscleStatusCard), findsNWidgets(2));
  });

  testWidgets('the clock ticks every minute and on app resume', (
    tester,
  ) async {
    var ticks = 0;
    final container = ProviderContainer()
      ..listen(currentTimeProvider, (_, __) => ticks++);

    await tester.pump(const Duration(minutes: 1));
    expect(ticks, 1);

    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    expect(ticks, 2);

    container.dispose();
  });
}
