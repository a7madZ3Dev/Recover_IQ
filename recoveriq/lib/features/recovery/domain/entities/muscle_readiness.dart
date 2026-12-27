import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_status.dart';

part 'muscle_readiness.freezed.dart';

/// How recovered one muscle group is at a specific moment.
@freezed
class MuscleReadiness with _$MuscleReadiness {
  /// Creates a readiness snapshot.
  const factory MuscleReadiness({
    required String muscleGroupId,

    /// 0 (exhausted) to 100 (fully recovered).
    required int recoveryPercent,
    required RecoveryStatus status,

    /// Estimated time until the muscle is ready; zero when it already is.
    required Duration timeUntilReady,
  }) = _MuscleReadiness;
}
