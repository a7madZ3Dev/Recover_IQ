import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Wall-clock time that drives time-based recovery decay in the UI.
///
/// Ticks once a minute, and again whenever the app returns to the foreground
/// because timers do not run reliably while it is suspended.
class CurrentTimeNotifier extends Notifier<DateTime> {
  static const _tickInterval = Duration(minutes: 1);

  @override
  DateTime build() {
    final timer = Timer.periodic(_tickInterval, (_) => _tick());
    final lifecycleListener = AppLifecycleListener(onResume: _tick);
    ref
      ..onDispose(timer.cancel)
      ..onDispose(lifecycleListener.dispose);
    return DateTime.now();
  }

  void _tick() => state = DateTime.now();
}

/// The current time, refreshed every minute and on app resume.
final currentTimeProvider = NotifierProvider<CurrentTimeNotifier, DateTime>(
  CurrentTimeNotifier.new,
);
