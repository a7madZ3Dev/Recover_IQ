import 'package:isar/isar.dart';

import 'package:recoveriq/features/workout/data/models/workout_model.dart';
import 'package:recoveriq/features/workout/domain/entities/workout.dart';
import 'package:recoveriq/features/workout/domain/repositories/workout_repository.dart';

class WorkoutRepositoryImpl implements WorkoutRepository {
  WorkoutRepositoryImpl(this._isar);

  final Isar _isar;

  @override
  Future<List<Workout>> getAll() async {
    final models = await _isar.workoutModels
        .where()
        .sortByPerformedAtDesc()
        .findAll();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<Workout?> getById(String id) async {
    final model = await _isar.workoutModels
        .filter()
        .workoutIdEqualTo(id)
        .findFirst();
    return model?.toEntity();
  }

  @override
  Future<void> save(Workout workout) async {
    final existing = await _isar.workoutModels
        .filter()
        .workoutIdEqualTo(workout.id)
        .findFirst();
    final model = WorkoutModel.fromEntity(workout);
    if (existing != null) model.id = existing.id;
    await _isar.writeTxn(() => _isar.workoutModels.put(model));
  }

  @override
  Future<void> delete(String id) async {
    final existing = await _isar.workoutModels
        .filter()
        .workoutIdEqualTo(id)
        .findFirst();
    if (existing != null) {
      await _isar.writeTxn(() => _isar.workoutModels.delete(existing.id));
    }
  }

  @override
  Stream<List<Workout>> watchAll() {
    return _isar.workoutModels
        .where()
        .watch(fireImmediately: true)
        .map((models) => models.map((m) => m.toEntity()).toList());
  }
}
