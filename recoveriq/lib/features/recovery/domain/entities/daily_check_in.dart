import 'package:freezed_annotation/freezed_annotation.dart';

part 'daily_check_in.freezed.dart';

/// The user's self-reported sleep and soreness for one calendar day.
@freezed
class DailyCheckIn with _$DailyCheckIn {
  /// Creates a check-in.
  const factory DailyCheckIn({
    /// Local midnight at the start of the day this check-in covers.
    required DateTime day,

    /// Last night's sleep, 1 (worst) to 10 (best).
    required int sleepQuality,

    /// Soreness from 1 (mild) to 5 (severe) by muscle group id. Muscles that
    /// are not sore are absent.
    @Default(<String, int>{}) Map<String, int> soreness,
  }) = _DailyCheckIn;
}

/// Calendar helpers for matching moments to check-ins.
extension CalendarDay on DateTime {
  /// Local midnight at the start of this date.
  DateTime get startOfDay => DateTime(year, month, day);
}
