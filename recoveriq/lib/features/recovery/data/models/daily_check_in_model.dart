import 'package:isar/isar.dart';
import 'package:recoveriq/features/recovery/domain/entities/daily_check_in.dart';

part 'daily_check_in_model.g.dart';

@collection
class DailyCheckInModel {
  /// The calendar day as yyyymmdd, so each day has at most one check-in and
  /// the day does not shift when the device changes time zone.
  Id id = Isar.autoIncrement;

  late int sleepQuality;
  late List<MuscleSorenessModel> soreness;

  DailyCheckInModel();

  static DailyCheckInModel fromEntity(DailyCheckIn checkIn) =>
      DailyCheckInModel()
        ..id =
            checkIn.day.year * 10000 + checkIn.day.month * 100 + checkIn.day.day
        ..sleepQuality = checkIn.sleepQuality
        ..soreness = [
          for (final MapEntry(key: groupId, value: level)
              in checkIn.soreness.entries)
            MuscleSorenessModel()
              ..muscleGroupId = groupId
              ..level = level,
        ];

  DailyCheckIn toEntity() => DailyCheckIn(
        day: DateTime(id ~/ 10000, id ~/ 100 % 100, id % 100),
        sleepQuality: sleepQuality,
        soreness: {for (final s in soreness) s.muscleGroupId: s.level},
      );
}

@embedded
class MuscleSorenessModel {
  late String muscleGroupId;
  late int level;

  MuscleSorenessModel();
}
