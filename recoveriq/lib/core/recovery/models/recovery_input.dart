import 'package:freezed_annotation/freezed_annotation.dart';

part 'recovery_input.freezed.dart';

@freezed
class RecoveryInput with _$RecoveryInput {
  const factory RecoveryInput({
    required double currentFatigue,
    required DateTime lastUpdated,
    required DateTime now,
    @Default(7) int sleepQuality,
    @Default(0) int sorenessOverride,
  }) = _RecoveryInput;
}
