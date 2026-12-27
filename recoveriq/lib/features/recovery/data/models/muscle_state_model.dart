import 'package:isar/isar.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_status.dart';

part 'muscle_state_model.g.dart';

@collection
class MuscleStateModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String muscleGroupId;

  late double fatigueScore;
  late DateTime lastUpdated;

  MuscleStateModel();

  static MuscleStateModel fromEntity(MuscleState state) =>
      MuscleStateModel()
        ..muscleGroupId = state.muscleGroupId
        ..fatigueScore = state.fatigueScore
        ..lastUpdated = state.lastUpdated;

  MuscleState toEntity() => MuscleState(
        muscleGroupId: muscleGroupId,
        fatigueScore: fatigueScore,
        lastUpdated: lastUpdated,
        status: _statusFromScore(fatigueScore),
      );

  static RecoveryStatus _statusFromScore(double score) {
    if (score >= 70) return RecoveryStatus.fatigued;
    if (score >= 30) return RecoveryStatus.moderate;
    return RecoveryStatus.ready;
  }
}
