import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:recoveriq/features/workout/domain/entities/exercise_set.dart';

part 'workout.freezed.dart';

@freezed
class Workout with _$Workout {
  const factory Workout({
    required String id,
    required DateTime performedAt,
    required List<ExerciseSet> sets,
    String? notes,
  }) = _Workout;
}
