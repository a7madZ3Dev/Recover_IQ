import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

import 'package:recoveriq/core/database/isar_service.dart';
import 'package:recoveriq/features/recovery/presentation/providers/recovery_providers.dart';
import 'package:recoveriq/features/workout/data/repositories/workout_repository_impl.dart';
import 'package:recoveriq/features/workout/domain/entities/workout.dart';
import 'package:recoveriq/features/workout/domain/repositories/workout_repository.dart';
import 'package:recoveriq/features/workout/domain/usecases/delete_workout_usecase.dart';
import 'package:recoveriq/features/workout/domain/usecases/log_workout_usecase.dart';

/// Provides the open [Isar] instance. Override in [ProviderScope] during tests.
final isarClientProvider = Provider<Isar>((ref) => IsarService.client);

/// Provides the [WorkoutRepository] backed by Isar.
final workoutRepositoryProvider = Provider<WorkoutRepository>((ref) {
  return WorkoutRepositoryImpl(ref.watch(isarClientProvider));
});

/// Async snapshot of all workouts (one-shot fetch).
final workoutsProvider = FutureProvider<List<Workout>>((ref) {
  return ref.watch(workoutRepositoryProvider).getAll();
});

/// Live stream of all workouts — rebuilds UI on any write.
final workoutsStreamProvider = StreamProvider<List<Workout>>((ref) {
  return ref.watch(workoutRepositoryProvider).watchAll();
});

/// Use case: persist a workout and update recovery to include it.
final logWorkoutUseCaseProvider = Provider<LogWorkoutUseCase>((ref) {
  return LogWorkoutUseCase(
    ref.watch(workoutRepositoryProvider),
    ref.watch(rebuildRecoveryUseCaseProvider),
  );
});

/// Use case: delete a workout and remove the fatigue it caused.
final deleteWorkoutUseCaseProvider = Provider<DeleteWorkoutUseCase>((ref) {
  return DeleteWorkoutUseCase(
    ref.watch(workoutRepositoryProvider),
    ref.watch(rebuildRecoveryUseCaseProvider),
  );
});
