abstract final class SraConstants {
  /// Base half-life of fatigue in hours (fatigue halves every N hours
  /// under default sleep quality).
  static const double baseFatigueHalfLifeHours = 48;

  /// Max fatigue a single set can add (at RPE 10, heavy weight).
  static const double maxFatiguePerSet = 12;

  /// Minimum fatigue per set (at RPE 1, light weight).
  static const double minFatiguePerSet = 1.5;

  /// Fatigue threshold above which a muscle is considered moderately fatigued.
  static const double moderateThreshold = 30;

  /// Fatigue threshold above which a muscle is considered fully fatigued.
  static const double fatiguedThreshold = 70;

  /// Sleep quality assumed for days without a check-in. Gives a neutral
  /// modifier of 1.
  static const int defaultSleepQuality = 7;

  /// Sleep modifier applied at sleepQuality = 1 (worst sleep).
  /// Lower values slow recovery.
  static const double sleepModifierMin = 0.6;

  /// Sleep modifier applied at sleepQuality = 10 (best sleep).
  /// Higher values speed recovery.
  static const double sleepModifierMax = 1.2;

  /// Maximum fatigue addition the user-reported soreness override can apply.
  static const double maxSorenessAddition = 15;
}
