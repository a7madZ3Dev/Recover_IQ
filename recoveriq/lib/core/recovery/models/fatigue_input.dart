import 'package:freezed_annotation/freezed_annotation.dart';

part 'fatigue_input.freezed.dart';

@freezed
class FatigueInput with _$FatigueInput {
  const factory FatigueInput({
    required String muscleGroupId,
    required int sets,
    required int reps,
    required double weightKg,
    required int rpe,
  }) = _FatigueInput;
}
