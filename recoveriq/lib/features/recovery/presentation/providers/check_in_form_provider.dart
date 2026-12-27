import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:recoveriq/core/recovery/sra_constants.dart';
import 'package:recoveriq/features/recovery/domain/entities/daily_check_in.dart';
import 'package:recoveriq/features/recovery/presentation/providers/recovery_providers.dart';

part 'check_in_form_provider.freezed.dart';

/// State of the daily check-in form.
@freezed
class CheckInFormState with _$CheckInFormState {
  /// Creates the form state.
  const factory CheckInFormState({
    required DailyCheckIn draft,
    @Default(false) bool isSaving,

    /// Whether the last attempt to save failed.
    @Default(false) bool saveFailed,
  }) = _CheckInFormState;
}

/// Edits today's check-in, starting from the saved one when there is one.
class CheckInFormNotifier extends AutoDisposeNotifier<CheckInFormState> {
  static const _initialSoreness = 3;

  @override
  CheckInFormState build() => CheckInFormState(
    draft:
        ref.read(todayCheckInProvider) ??
        DailyCheckIn(
          day: DateTime.now().startOfDay,
          sleepQuality: SraConstants.defaultSleepQuality,
        ),
  );

  /// Sets last night's sleep quality, 1–10.
  void setSleepQuality(int quality) {
    state = state.copyWith.draft(sleepQuality: quality);
  }

  /// Marks a muscle as sore, or clears it if it already is.
  void toggleSore(String muscleGroupId) {
    final soreness = {...state.draft.soreness};
    if (soreness.remove(muscleGroupId) == null) {
      soreness[muscleGroupId] = _initialSoreness;
    }
    state = state.copyWith.draft(soreness: soreness);
  }

  /// Sets how sore a muscle is, 1–5.
  void setSoreness(String muscleGroupId, int level) {
    state = state.copyWith.draft(
      soreness: {...state.draft.soreness, muscleGroupId: level},
    );
  }

  /// Saves the check-in. Returns whether saving succeeded.
  Future<bool> save() async {
    if (state.isSaving) return false;
    state = state.copyWith(isSaving: true, saveFailed: false);
    try {
      await ref.read(saveCheckInUseCaseProvider).execute(state.draft);
      return true;
    } on Exception {
      state = state.copyWith(isSaving: false, saveFailed: true);
      return false;
    }
  }
}

/// The check-in form; exists only while the sheet is open.
final checkInFormProvider =
    NotifierProvider.autoDispose<CheckInFormNotifier, CheckInFormState>(
      CheckInFormNotifier.new,
    );
