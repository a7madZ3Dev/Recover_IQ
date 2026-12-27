import 'package:recoveriq/core/recovery/sra_calculator.dart';
import 'package:recoveriq/features/recovery/domain/repositories/recovery_repository.dart';

class RefreshRecoveryUseCase {
  RefreshRecoveryUseCase(this._repository);

  final RecoveryRepository _repository;

  /// Decays every tracked muscle's fatigue up to "now" and persists the result.
  Future<void> execute({int sleepQuality = 7}) async {
    final states = await _repository.getAllMuscleStates();
    final refreshed = SraCalculator.refreshAllStates(
      states: states,
      now: DateTime.now(),
      sleepQuality: sleepQuality,
    );
    for (final state in refreshed) {
      await _repository.saveMuscleState(state);
    }
  }
}
