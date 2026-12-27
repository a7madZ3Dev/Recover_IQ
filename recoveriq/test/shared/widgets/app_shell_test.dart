import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recoveriq/app.dart';
import 'package:recoveriq/features/body_map/presentation/screens/body_map_screen.dart';
import 'package:recoveriq/features/recovery/presentation/screens/dashboard_screen.dart';
import 'package:recoveriq/features/settings/presentation/screens/settings_screen.dart';
import 'package:recoveriq/features/workout/presentation/screens/workout_log_screen.dart';

void main() {
  testWidgets('boots to Dashboard and switches between all 4 tabs', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: RecoverIQApp()));
    await tester.pumpAndSettle();

    expect(find.byType(DashboardScreen), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    await tester.tap(find.byIcon(Icons.fitness_center_rounded));
    await tester.pumpAndSettle();
    expect(find.byType(WorkoutLogScreen), findsOneWidget);

    await tester.tap(find.byIcon(Icons.accessibility_new_rounded));
    await tester.pumpAndSettle();
    expect(find.byType(BodyMapScreen), findsOneWidget);

    await tester.tap(find.byIcon(Icons.settings_rounded));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsScreen), findsOneWidget);

    await tester.tap(find.byIcon(Icons.dashboard_rounded));
    await tester.pumpAndSettle();
    expect(find.byType(DashboardScreen), findsOneWidget);
  });
}
