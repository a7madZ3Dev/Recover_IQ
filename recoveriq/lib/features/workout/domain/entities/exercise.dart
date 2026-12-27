import 'package:freezed_annotation/freezed_annotation.dart';

part 'exercise.freezed.dart';

/// A catalog exercise mapping to the muscle groups it trains.
@freezed
class Exercise with _$Exercise {
  /// Creates an exercise.
  const factory Exercise({
    required String id,
    required String name,

    /// Receives 100% of the fatigue stimulus.
    required String primaryMuscleGroupId,

    /// Each receives 50% of the stimulus.
    @Default(<String>[]) List<String> secondaryMuscleGroupIds,
  }) = _Exercise;
}
