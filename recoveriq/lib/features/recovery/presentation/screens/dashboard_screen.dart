import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:recoveriq/core/constants/app_spacing.dart';
import 'package:recoveriq/core/constants/app_strings.dart';
import 'package:recoveriq/core/router/app_router.dart';
import 'package:recoveriq/features/recovery/domain/entities/recovery_summary.dart';
import 'package:recoveriq/features/recovery/presentation/providers/recovery_providers.dart';
import 'package:recoveriq/features/recovery/presentation/widgets/check_in_card.dart';
import 'package:recoveriq/features/recovery/presentation/widgets/muscle_status_card.dart';
import 'package:recoveriq/features/recovery/presentation/widgets/ready_muscle_chip.dart';
import 'package:recoveriq/features/recovery/presentation/widgets/recovery_summary_card.dart';
import 'package:recoveriq/shared/theme/app_text_styles.dart';
import 'package:recoveriq/shared/widgets/empty_state.dart';

/// Recovery dashboard: which muscles are ready to train, and when the rest
/// will be.
class DashboardScreen extends ConsumerWidget {
  /// Creates the dashboard screen.
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(recoverySummaryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.dashboard)),
      body: summaryAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => const Center(
          child: Text(
            AppStrings.somethingWentWrong,
            style: AppTextStyles.bodySecondary,
          ),
        ),
        data: (summary) => summary.hasTrackedMuscles
            ? _RecoveryOverview(summary: summary)
            : EmptyState(
                icon: Icons.monitor_heart_outlined,
                title: AppStrings.noRecoveryDataYet,
                subtitle: AppStrings.logToTrackRecovery,
                actionLabel: AppStrings.logWorkout,
                onAction: () => context.push(AppRoutes.newWorkout),
              ),
      ),
    );
  }
}

class _RecoveryOverview extends StatelessWidget {
  const _RecoveryOverview({required this.summary});

  /// Keeps cards readable on tablets and desktop windows.
  static const double _maxContentWidth = 640;

  final RecoverySummary summary;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              RecoverySummaryCard(summary: summary),
              const SizedBox(height: AppSpacing.sm + AppSpacing.xs),
              const CheckInCard(),
              if (summary.ready.isNotEmpty) ...[
                const _SectionHeader(AppStrings.readyToTrain),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final muscle in summary.ready)
                      ReadyMuscleChip(
                        key: ValueKey(muscle.muscleGroupId),
                        muscle: muscle,
                      ),
                  ],
                ),
              ],
              if (summary.recovering.isNotEmpty) ...[
                const _SectionHeader(AppStrings.stillRecovering),
                for (final muscle in summary.recovering)
                  Padding(
                    key: ValueKey(muscle.muscleGroupId),
                    padding: const EdgeInsets.only(
                      bottom: AppSpacing.sm + AppSpacing.xs,
                    ),
                    child: MuscleStatusCard(muscle: muscle),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.lg,
        bottom: AppSpacing.sm + AppSpacing.xs,
      ),
      child: Semantics(
        header: true,
        child: Text(title, style: AppTextStyles.title),
      ),
    );
  }
}
