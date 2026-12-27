import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:recoveriq/features/recovery/data/models/daily_check_in_model.dart';
import 'package:recoveriq/features/recovery/data/models/muscle_state_model.dart';
import 'package:recoveriq/features/workout/data/models/workout_model.dart';

class IsarService {
  IsarService._();

  static late Isar _isar;

  /// Opens the Isar database. Must be called once before [client] is accessed.
  static Future<void> initialize() async {
    final dir = await getApplicationSupportDirectory();
    await dir.create(recursive: true);
    _isar = await Isar.open(
      [WorkoutModelSchema, MuscleStateModelSchema, DailyCheckInModelSchema],
      directory: dir.path,
    );
  }

  /// The open Isar instance. Throws if [initialize] has not been called.
  static Isar get client => _isar;
}
