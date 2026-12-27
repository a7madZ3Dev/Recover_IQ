import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recoveriq/features/recovery/data/repositories/recovery_repository_impl.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_summary.dart';
import 'package:recoveriq/features/recovery/domain/repositories/recovery_repository.dart';
import 'package:recoveriq/features/recovery/domain/usecases/apply_workout_usecase.dart';
import 'package:recoveriq/features/recovery/domain/usecases/rebuild_recovery_usecase.dart';
import 'package:recoveriq/features/recovery/domain/usecases/refresh_recovery_usecase.dart';
import 'package:recoveriq/features/recovery/domain/usecases/summarize_recovery_usecase.dart';
import 'package:recoveriq/features/recovery/presentation/providers/current_time_provider.dart';
import 'package:recoveriq/features/workout/presentation/providers/workout_providers.dart';

/// Provides the [RecoveryRepository] backed by Isar.
final recoveryRepositoryProvider = Provider<RecoveryRepository>((ref) {
  return RecoveryRepositoryImpl(ref.watch(isarClientProvider));
});

/// Live stream of all muscle states — rebuilds UI on any write.
final muscleStatesProvider = StreamProvider<List<MuscleState>>((ref) {
  return ref.watch(recoveryRepositoryProvider).watchAllMuscleStates();
});

/// Use case: project stored muscle states to a point in time for display.
final summarizeRecoveryUseCaseProvider = Provider<SummarizeRecoveryUseCase>(
  (ref) => const SummarizeRecoveryUseCase(),
);

/// Dashboard summary — updates on every logged workout and as time passes.
final recoverySummaryProvider = Provider<AsyncValue<RecoverySummary>>((ref) {
  final now = ref.watch(currentTimeProvider);
  final summarize = ref.watch(summarizeRecoveryUseCaseProvider);
  return ref
      .watch(muscleStatesProvider)
      .whenData((states) => summarize.execute(states: states, now: now));
});

/// Use case: apply a logged workout to the recovery state.
final applyWorkoutUseCaseProvider = Provider<ApplyWorkoutUseCase>((ref) {
  return ApplyWorkoutUseCase(ref.watch(recoveryRepositoryProvider));
});

/// Use case: recalculate recovery from the full training history.
final rebuildRecoveryUseCaseProvider = Provider<RebuildRecoveryUseCase>((ref) {
  return RebuildRecoveryUseCase(ref.watch(recoveryRepositoryProvider));
});

/// Use case: refresh all muscle states with time-based decay.
final refreshRecoveryUseCaseProvider = Provider<RefreshRecoveryUseCase>((ref) {
  return RefreshRecoveryUseCase(ref.watch(recoveryRepositoryProvider));
});
