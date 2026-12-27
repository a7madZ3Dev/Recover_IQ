import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recoveriq/features/recovery/data/repositories/check_in_repository_impl.dart';
import 'package:recoveriq/features/recovery/data/repositories/recovery_repository_impl.dart';
import 'package:recoveriq/features/recovery/domain/entities/daily_check_in.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_summary.dart';
import 'package:recoveriq/features/recovery/domain/repositories/check_in_repository.dart';
import 'package:recoveriq/features/recovery/domain/repositories/recovery_repository.dart';
import 'package:recoveriq/features/recovery/domain/usecases/apply_workout_usecase.dart';
import 'package:recoveriq/features/recovery/domain/usecases/rebuild_recovery_usecase.dart';
import 'package:recoveriq/features/recovery/domain/usecases/refresh_recovery_usecase.dart';
import 'package:recoveriq/features/recovery/domain/usecases/save_check_in_usecase.dart';
import 'package:recoveriq/features/recovery/domain/usecases/summarize_recovery_usecase.dart';
import 'package:recoveriq/features/recovery/presentation/providers/current_time_provider.dart';
import 'package:recoveriq/features/workout/presentation/providers/workout_providers.dart';

/// Provides the [RecoveryRepository] backed by Isar.
final recoveryRepositoryProvider = Provider<RecoveryRepository>((ref) {
  return RecoveryRepositoryImpl(ref.watch(isarClientProvider));
});

/// Provides the [CheckInRepository] backed by Isar.
final checkInRepositoryProvider = Provider<CheckInRepository>((ref) {
  return CheckInRepositoryImpl(ref.watch(isarClientProvider));
});

/// Live stream of all daily check-ins.
final checkInsProvider = StreamProvider<List<DailyCheckIn>>((ref) {
  return ref.watch(checkInRepositoryProvider).watchAll();
});

/// Live stream of all muscle states — rebuilds UI on any write.
final muscleStatesProvider = StreamProvider<List<MuscleState>>((ref) {
  return ref.watch(recoveryRepositoryProvider).watchAllMuscleStates();
});

/// Use case: project stored muscle states to a point in time for display.
final summarizeRecoveryUseCaseProvider = Provider<SummarizeRecoveryUseCase>(
  (ref) => const SummarizeRecoveryUseCase(),
);

/// Dashboard summary — updates on every workout and check-in, and over time.
final recoverySummaryProvider = Provider<AsyncValue<RecoverySummary>>((ref) {
  final now = ref.watch(currentTimeProvider);
  final summarize = ref.watch(summarizeRecoveryUseCaseProvider);
  final checkIns = ref.watch(checkInsProvider);
  return switch (ref.watch(muscleStatesProvider)) {
    AsyncValue(valueOrNull: final states?) => checkIns.whenData(
      (checkIns) =>
          summarize.execute(states: states, now: now, checkIns: checkIns),
    ),
    AsyncError(:final error, :final stackTrace) => AsyncError(
      error,
      stackTrace,
    ),
    _ => const AsyncLoading(),
  };
});

/// Today's check-in, or null if the user has not checked in yet.
final todayCheckInProvider = Provider<DailyCheckIn?>((ref) {
  final today = ref.watch(currentTimeProvider).startOfDay;
  final checkIns = ref.watch(checkInsProvider).valueOrNull ?? const [];
  return checkIns.where((checkIn) => checkIn.day == today).firstOrNull;
});

/// Use case: save a daily check-in and update recovery to reflect it.
final saveCheckInUseCaseProvider = Provider<SaveCheckInUseCase>((ref) {
  return SaveCheckInUseCase(
    ref.watch(checkInRepositoryProvider),
    ref.watch(workoutRepositoryProvider),
    ref.watch(rebuildRecoveryUseCaseProvider),
  );
});

/// Use case: apply a logged workout to the recovery state.
final applyWorkoutUseCaseProvider = Provider<ApplyWorkoutUseCase>((ref) {
  return ApplyWorkoutUseCase(ref.watch(recoveryRepositoryProvider));
});

/// Use case: recalculate recovery from the full training history.
final rebuildRecoveryUseCaseProvider = Provider<RebuildRecoveryUseCase>((ref) {
  return RebuildRecoveryUseCase(
    ref.watch(recoveryRepositoryProvider),
    ref.watch(checkInRepositoryProvider),
  );
});

/// Use case: refresh all muscle states with time-based decay.
final refreshRecoveryUseCaseProvider = Provider<RefreshRecoveryUseCase>((ref) {
  return RefreshRecoveryUseCase(ref.watch(recoveryRepositoryProvider));
});
