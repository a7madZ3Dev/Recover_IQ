import 'package:isar/isar.dart';
import 'package:recoveriq/features/recovery/data/models/muscle_state_model.dart';
import 'package:recoveriq/features/recovery/domain/entities/muscle_state.dart';
import 'package:recoveriq/features/recovery/domain/repositories/recovery_repository.dart';

class RecoveryRepositoryImpl implements RecoveryRepository {
  RecoveryRepositoryImpl(this._isar);

  final Isar _isar;

  @override
  Future<List<MuscleState>> getAllMuscleStates() async {
    final models = await _isar.muscleStateModels.where().findAll();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<MuscleState?> getMuscleState(String muscleGroupId) async {
    final model = await _isar.muscleStateModels
        .filter()
        .muscleGroupIdEqualTo(muscleGroupId)
        .findFirst();
    return model?.toEntity();
  }

  @override
  Future<void> saveMuscleState(MuscleState state) async {
    final existing = await _isar.muscleStateModels
        .filter()
        .muscleGroupIdEqualTo(state.muscleGroupId)
        .findFirst();
    final model = MuscleStateModel.fromEntity(state);
    if (existing != null) model.id = existing.id;
    await _isar.writeTxn(() => _isar.muscleStateModels.put(model));
  }

  @override
  Future<void> replaceAllMuscleStates(List<MuscleState> states) async {
    final models = states.map(MuscleStateModel.fromEntity).toList();
    await _isar.writeTxn(() async {
      await _isar.muscleStateModels.clear();
      await _isar.muscleStateModels.putAll(models);
    });
  }

  @override
  Stream<List<MuscleState>> watchAllMuscleStates() {
    return _isar.muscleStateModels
        .where()
        .watch(fireImmediately: true)
        .map((models) => models.map((m) => m.toEntity()).toList());
  }
}
