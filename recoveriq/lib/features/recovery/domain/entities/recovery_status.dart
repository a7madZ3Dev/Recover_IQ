import 'package:flutter/material.dart';
import 'package:recoveriq/core/constants/app_strings.dart';
import 'package:recoveriq/shared/theme/app_colors.dart';

/// Traffic-light readiness state derived from a muscle's fatigue score.
enum RecoveryStatus { ready, moderate, fatigued }

/// UI helpers for [RecoveryStatus].
extension RecoveryStatusX on RecoveryStatus {
  /// Traffic-light color for this status.
  Color get color {
    switch (this) {
      case RecoveryStatus.ready:
        return AppColors.recoveryReady;
      case RecoveryStatus.moderate:
        return AppColors.recoveryModerate;
      case RecoveryStatus.fatigued:
        return AppColors.recoveryFatigued;
    }
  }

  /// User-visible label for this status.
  String get label {
    switch (this) {
      case RecoveryStatus.ready:
        return AppStrings.ready;
      case RecoveryStatus.moderate:
        return AppStrings.moderate;
      case RecoveryStatus.fatigued:
        return AppStrings.fatigued;
    }
  }
}
