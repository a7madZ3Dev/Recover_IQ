import 'package:flutter/material.dart';

import 'package:recoveriq/core/constants/app_strings.dart';
import 'package:recoveriq/core/router/app_router.dart';
import 'package:recoveriq/shared/theme/app_theme.dart';

/// Root application widget. ProviderScope is provided by the entry points.
class RecoverIQApp extends StatelessWidget {
  const RecoverIQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppStrings.appName,
      theme: AppTheme.dark,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      routerConfig: appRouter,
    );
  }
}
