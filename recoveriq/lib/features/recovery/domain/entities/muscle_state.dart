import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_status.dart';

part 'muscle_state.freezed.dart';

@freezed
class MuscleState with _$MuscleState {
  const factory MuscleState({
    required String muscleGroupId,
    required double fatigueScore,
    required DateTime lastUpdated,
    required RecoveryStatus status,
  }) = _MuscleState;
}
