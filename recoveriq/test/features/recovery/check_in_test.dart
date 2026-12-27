import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recoveriq/features/recovery/domain/entities/daily_check_in.dart';
import 'package:recoveriq/features/recovery/domain/usecases/save_check_in_usecase.dart';
import 'package:recoveriq/features/recovery/presentation/providers/recovery_providers.dart';
import 'package:recoveriq/features/recovery/presentation/widgets/check_in_card.dart';
import 'package:recoveriq/features/recovery/presentation/widgets/check_in_sheet.dart';
import 'package:recoveriq/shared/theme/app_theme.dart';

import '../../helpers/fake_check_in_repository.dart';

class _SaveOnly implements SaveCheckInUseCase {
  _SaveOnly(this._repository);

  final FakeCheckInRepository _repository;

  @override
  Future<void> execute(DailyCheckIn checkIn) => _repository.save(checkIn);
}

void main() {
  late FakeCheckInRepository repository;

  setUp(() => repository = FakeCheckInRepository());

  Future<void> pumpCard(WidgetTester tester, {double textScale = 1}) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          checkInRepositoryProvider.overrideWithValue(repository),
          saveCheckInUseCaseProvider.overrideWithValue(_SaveOnly(repository)),
        ],
        child: MaterialApp(
          theme: AppTheme.dark,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: const Scaffold(body: CheckInCard()),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tapChip(WidgetTester tester, String label) async {
    await tester.tap(find.widgetWithText(FilterChip, label));
    await tester.pumpAndSettle();
  }

  testWidgets('saves sleep and soreness, then shows and edits them', (
    tester,
  ) async {
    await pumpCard(tester);
    await tester.tap(find.byType(CheckInCard));
    await tester.pumpAndSettle();
    expect(find.text('7/10'), findsOneWidget);

    tester.widget<Slider>(find.byType(Slider)).onChanged!(4);
    await tapChip(tester, 'Chest');
    await tapChip(tester, 'Abs');
    expect(find.text('3/5'), findsNWidgets(2));
    await tapChip(tester, 'Abs');
    expect(find.text('3/5'), findsOneWidget);
    tester.widget<Slider>(find.byType(Slider).last).onChanged!(5);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.byType(CheckInSheet), findsNothing);
    expect(await repository.getAll(), [
      DailyCheckIn(
        day: DateTime.now().startOfDay,
        sleepQuality: 4,
        soreness: const {'chest': 5},
      ),
    ]);
    expect(find.text('Sleep 4/10 · 1 sore muscle'), findsOneWidget);

    await tester.tap(find.byType(CheckInCard));
    await tester.pumpAndSettle();
    expect(find.text('4/10'), findsOneWidget);
    expect(find.text('5/5'), findsOneWidget);
  });

  testWidgets('a failed save keeps the sheet open with the input', (
    tester,
  ) async {
    repository.failSaves = true;
    await pumpCard(tester);
    await tester.tap(find.byType(CheckInCard));
    await tester.pumpAndSettle();
    await tapChip(tester, 'Chest');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Could not save check-in'), findsOneWidget);
    expect(find.text('3/5'), findsOneWidget);

    repository.failSaves = false;
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.byType(CheckInSheet), findsNothing);
  });

  testWidgets('fits a small phone with large text', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpCard(tester, textScale: 2);
    await tester.tap(find.byType(CheckInCard));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
