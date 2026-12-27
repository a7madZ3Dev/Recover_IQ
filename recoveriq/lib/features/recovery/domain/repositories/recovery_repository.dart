import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';

abstract class RecoveryRepository {
  /// Returns the current fatigue state for all muscle groups.
  Future<List<MuscleState>> getAllMuscleStates();

  /// Returns the state for a specific muscle group, or null if not yet tracked.
  Future<MuscleState?> getMuscleState(String muscleGroupId);

  /// Persists or updates the fatigue state for a muscle group.
  Future<void> saveMuscleState(MuscleState state);

  /// Atomically replaces every stored state with [states].
  Future<void> replaceAllMuscleStates(List<MuscleState> states);

  /// Emits the full list of muscle states whenever any state changes.
  Stream<List<MuscleState>> watchAllMuscleStates();
}
