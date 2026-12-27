import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recoveriq/core/constants/app_strings.dart';

/// Body map visualization — placeholder until Step 7.
class BodyMapScreen extends ConsumerWidget {
  /// Creates the body map screen.
  const BodyMapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.bodyMap)),
      body: const Center(child: Text(AppStrings.bodyMap)),
    );
  }
}
