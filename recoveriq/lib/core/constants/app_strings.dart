/// All user-visible copy for RecoverIQ.
abstract final class AppStrings {
  /// App display name.
  static const appName = 'RecoverIQ';

  /// Dashboard tab / screen title.
  static const dashboard = 'Dashboard';

  /// Workouts tab / screen title.
  static const workouts = 'Workouts';

  /// Recovery section title.
  static const recovery = 'Recovery';

  /// Workout section title.
  static const workout = 'Workout';

  /// Body map tab / screen title.
  static const bodyMap = 'Body Map';

  /// Settings tab / screen title.
  static const settings = 'Settings';

  /// Premium upsell label.
  static const premium = 'Go Premium';

  /// Recovery status: ready to train.
  static const ready = 'Ready';

  /// Recovery status: moderately recovered.
  static const moderate = 'Moderate';

  /// Recovery status: still recovering.
  static const recovering = 'Recovering';

  /// Recovery status: fatigued.
  static const fatigued = 'Fatigued';

  /// Log workout action label.
  static const logWorkout = 'Log Workout';

  /// Premium purchase call to action.
  static const unlockPremium = 'Unlock Premium';

  /// Empty workout list title.
  static const noWorkoutsYet = 'No workouts yet';

  /// Empty workout list subtitle.
  static const logFirstSession = 'Log your first session';

  /// Add exercise action.
  static const addExercise = 'Add Exercise';

  /// Generic save action.
  static const save = 'Save';

  /// Generic add action.
  static const add = 'Add';

  /// Generic cancel action.
  static const cancel = 'Cancel';

  /// Generic delete action.
  static const delete = 'Delete';

  /// Delete workout dialog title.
  static const deleteWorkoutTitle = 'Delete workout?';

  /// Delete workout dialog body.
  static const deleteWorkoutMessage =
      'This will remove the workout permanently.';

  /// Discard draft dialog title.
  static const discardWorkoutTitle = 'Discard workout?';

  /// Discard draft dialog body.
  static const discardWorkoutMessage = 'Your unsaved changes will be lost.';

  /// Discard draft confirm action.
  static const discard = 'Discard';

  /// Discard draft dismiss action.
  static const keepEditing = 'Keep Editing';

  /// Snackbar after a successful save.
  static const workoutLogged = 'Workout logged';

  /// Snackbar after a failed save.
  static const workoutSaveFailed = 'Could not save workout';

  /// Notes field hint.
  static const notes = 'Notes';

  /// Exercise search field hint.
  static const searchExercises = 'Search exercises';

  /// Sets stepper label.
  static const setsLabel = 'Sets';

  /// Reps stepper label.
  static const repsLabel = 'Reps';

  /// Weight field label.
  static const weightLabel = 'Weight (kg)';

  /// RPE slider label.
  static const rpeLabel = 'RPE';

  /// Relative date: today.
  static const today = 'Today';

  /// Relative date: yesterday.
  static const yesterday = 'Yesterday';

  /// Muscle-group filter chip that clears the filter.
  static const allGroups = 'All';

  /// Empty dashboard title.
  static const noRecoveryDataYet = 'No recovery data yet';

  /// Empty dashboard subtitle.
  static const logToTrackRecovery =
      'Log a workout to see which muscles are ready to train';

  /// Dashboard overall recovery card title.
  static const overallRecovery = 'Overall recovery';

  /// Dashboard section: muscles that can be trained now.
  static const readyToTrain = 'Ready to train';

  /// Dashboard section: muscles that still need rest.
  static const stillRecovering = 'Still recovering';

  /// Daily check-in card and sheet title.
  static const dailyCheckIn = 'Daily check-in';

  /// Check-in card prompt before today's check-in.
  static const checkInPrompt =
      'Add your sleep and soreness for a more accurate estimate';

  /// Sleep slider label.
  static const sleepQualityLabel = 'How well did you sleep last night?';

  /// Soreness section label.
  static const sorenessLabel = 'Which muscles are sore?';

  /// Soreness section hint.
  static const sorenessHint = 'Tap a muscle, then set how sore it is';

  /// Error shown in the check-in sheet after a failed save.
  static const checkInSaveFailed = 'Could not save check-in';

  /// Generic error message for failed async loads.
  static const somethingWentWrong = 'Something went wrong';

  /// Display labels for the 15 canonical muscle group ids.
  static const muscleGroupLabels = <String, String>{
    'chest': 'Chest',
    'front_delts': 'Front Delts',
    'side_delts': 'Side Delts',
    'rear_delts': 'Rear Delts',
    'biceps': 'Biceps',
    'triceps': 'Triceps',
    'forearms': 'Forearms',
    'upper_back': 'Upper Back',
    'lats': 'Lats',
    'lower_back': 'Lower Back',
    'abs': 'Abs',
    'glutes': 'Glutes',
    'quads': 'Quads',
    'hamstrings': 'Hamstrings',
    'calves': 'Calves',
  };

  /// '3 × 10 @ 20 kg' summary for a logged set row.
  static String setSummary(int sets, int reps, double weightKg) =>
      '$sets × $reps @ ${weightKg % 1 == 0 ? weightKg.toInt() : weightKg} kg';

  /// '85%' text.
  static String percent(int value) => '$value%';

  /// Explains what the overall recovery figure averages.
  static String averageAcrossMuscles(int count) =>
      'Average across $count muscle groups';

  /// 'Ready in about 14 hours' estimate: hours up to two days, then days.
  static String readyIn(Duration duration) {
    final hours = (duration.inMinutes / Duration.minutesPerHour).ceil();
    if (hours <= 1) return 'Ready within an hour';
    if (hours <= 48) return 'Ready in about $hours hours';
    return 'Ready in about ${(hours / Duration.hoursPerDay).round()} days';
  }

  /// '7/10' text for a rating on a fixed scale.
  static String rating(int value, int max) => '$value/$max';

  /// 'Sleep 7/10 · 2 sore muscles' check-in summary.
  static String checkInSummary(int sleepQuality, int soreCount) {
    final soreness = switch (soreCount) {
      0 => 'No soreness',
      1 => '1 sore muscle',
      _ => '$soreCount sore muscles',
    };
    return 'Sleep ${rating(sleepQuality, 10)} · $soreness';
  }

  /// 'RPE 7' badge text.
  static String rpeBadge(int rpe) => 'RPE $rpe';

  /// 'n sets' summary.
  static String setsCount(int count) => '$count sets';

  /// 'x,xxx kg' volume text from a pre-formatted number.
  static String volumeKg(String formatted) => '$formatted kg';
}
