import 'package:recoveriq/features/recovery/domain/entities/daily_check_in.dart';

abstract class CheckInRepository {
  /// Returns every saved check-in.
  Future<List<DailyCheckIn>> getAll();

  /// Persists [checkIn], replacing any existing one for the same day.
  Future<void> save(DailyCheckIn checkIn);

  /// Emits every check-in whenever any of them changes.
  Stream<List<DailyCheckIn>> watchAll();
}
