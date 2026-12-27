import 'package:isar/isar.dart';
import 'package:recoveriq/features/recovery/data/models/daily_check_in_model.dart';
import 'package:recoveriq/features/recovery/domain/entities/daily_check_in.dart';
import 'package:recoveriq/features/recovery/domain/repositories/check_in_repository.dart';

class CheckInRepositoryImpl implements CheckInRepository {
  CheckInRepositoryImpl(this._isar);

  final Isar _isar;

  @override
  Future<List<DailyCheckIn>> getAll() async {
    final models = await _isar.dailyCheckInModels.where().findAll();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> save(DailyCheckIn checkIn) => _isar.writeTxn(
        () => _isar.dailyCheckInModels
            .put(DailyCheckInModel.fromEntity(checkIn)),
      );

  @override
  Stream<List<DailyCheckIn>> watchAll() => _isar.dailyCheckInModels
      .where()
      .watch(fireImmediately: true)
      .map((models) => models.map((m) => m.toEntity()).toList());
}
