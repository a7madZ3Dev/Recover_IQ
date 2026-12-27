import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_readiness.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_status.dart';

part 'recovery_summary.freezed.dart';

/// Whole-body recovery snapshot shown on the dashboard.
@freezed
class RecoverySummary with _$RecoverySummary {
  /// Creates a summary.
  const factory RecoverySummary({
    /// Average recovery across every muscle group, 0–100.
    required int overallPercent,

    /// Muscles that can be trained now, in canonical muscle-group order.
    required List<MuscleReadiness> ready,

    /// Muscles still recovering, soonest-ready first.
    required List<MuscleReadiness> recovering,

    /// False until a workout has produced fatigue for at least one muscle.
    required bool hasTrackedMuscles,
  }) = _RecoverySummary;

  const RecoverySummary._();

  /// Total number of muscle groups in the summary.
  int get muscleCount => ready.length + recovering.length;

  /// Number of muscles with [RecoveryStatus.moderate] fatigue.
  int get moderateCount => _countWhere(RecoveryStatus.moderate);

  /// Number of muscles that are [RecoveryStatus.fatigued].
  int get fatiguedCount => _countWhere(RecoveryStatus.fatigued);

  int _countWhere(RecoveryStatus status) =>
      recovering.where((muscle) => muscle.status == status).length;
}
