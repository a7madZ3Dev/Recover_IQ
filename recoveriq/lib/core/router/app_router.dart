import 'package:go_router/go_router.dart';
import 'package:recoveriq/features/body_map/presentation/screens/body_map_screen.dart';
import 'package:recoveriq/features/recovery/presentation/screens/dashboard_screen.dart';
import 'package:recoveriq/features/settings/presentation/screens/settings_screen.dart';
import 'package:recoveriq/features/workout/presentation/screens/log_workout_screen.dart';
import 'package:recoveriq/features/workout/presentation/screens/workout_log_screen.dart';
import 'package:recoveriq/shared/widgets/app_shell.dart';

/// Route path constants.
abstract final class AppRoutes {
  /// Recovery dashboard (initial location).
  static const dashboard = '/dashboard';

  /// Workout logger.
  static const workouts = '/workouts';

  /// Body map visualization.
  static const bodyMap = '/body-map';

  /// Settings.
  static const settings = '/settings';

  /// Full-screen workout logging form.
  static const newWorkout = '/workouts/new';
}

/// App-wide router with a 4-tab stateful shell.
final appRouter = GoRouter(
  initialLocation: AppRoutes.dashboard,
  routes: [
    // Pushed above the shell — full screen, no bottom nav.
    GoRoute(
      path: AppRoutes.newWorkout,
      builder: (context, state) => const LogWorkoutScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.dashboard,
              builder: (context, state) => const DashboardScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.workouts,
              builder: (context, state) => const WorkoutLogScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.bodyMap,
              builder: (context, state) => const BodyMapScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.settings,
              builder: (context, state) => const SettingsScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
