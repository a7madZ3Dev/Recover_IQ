import 'package:recoveriq/features/recovery/domain/entities/daily_check_in.dart';
import 'package:recoveriq/features/recovery/domain/repositories/check_in_repository.dart';
import 'package:recoveriq/features/recovery/domain/usecases/rebuild_recovery_usecase.dart';
import 'package:recoveriq/features/workout/domain/repositories/workout_repository.dart';
import 'package:recoveriq/features/workout/domain/usecases/workout_fatigue_inputs.dart';

/// Saves a daily check-in and updates recovery to reflect it.
class SaveCheckInUseCase {
  /// Creates the use case.
  SaveCheckInUseCase(
    this._checkInRepository,
    this._workoutRepository,
    this._rebuildRecoveryUseCase,
  );

  final CheckInRepository _checkInRepository;
  final WorkoutRepository _workoutRepository;
  final RebuildRecoveryUseCase _rebuildRecoveryUseCase;

  /// Saves [checkIn], then recalculates recovery, because fatigue stored by
  /// a workout logged later that day already includes the day's decay.
  Future<void> execute(DailyCheckIn checkIn) async {
    await _checkInRepository.save(checkIn);
    final history = await _workoutRepository.getAll();
    await _rebuildRecoveryUseCase.execute(history.toTrainingSessions());
  }
}
