import 'dart:async';

import 'package:recoveriq/features/recovery/domain/entities/daily_check_in.dart';
import 'package:recoveriq/features/recovery/domain/repositories/check_in_repository.dart';

/// In-memory [CheckInRepository] for tests.
class FakeCheckInRepository implements CheckInRepository {
  final _checkIns = <DateTime, DailyCheckIn>{};
  final _controller = StreamController<List<DailyCheckIn>>.broadcast();

  /// Makes [save] throw while true.
  bool failSaves = false;

  @override
  Future<List<DailyCheckIn>> getAll() async => _checkIns.values.toList();

  @override
  Future<void> save(DailyCheckIn checkIn) async {
    if (failSaves) throw Exception('db');
    _checkIns[checkIn.day] = checkIn;
    _controller.add(_checkIns.values.toList());
  }

  @override
  Stream<List<DailyCheckIn>> watchAll() async* {
    yield _checkIns.values.toList();
    yield* _controller.stream;
  }
}
