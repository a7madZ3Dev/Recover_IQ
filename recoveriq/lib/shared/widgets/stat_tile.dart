import 'package:flutter/material.dart';

import 'package:recoveriq/core/constants/app_spacing.dart';
import 'package:recoveriq/shared/theme/app_text_styles.dart';

/// Vertical stat tile: large number with a caption label underneath.
class StatTile extends StatelessWidget {
  /// Creates a tile showing [value] above [label].
  const StatTile({
    required this.value,
    required this.label,
    this.color,
    super.key,
  });

  /// The stat value, already formatted for display.
  final String value;

  /// Caption shown below the value.
  final String label;

  /// Optional override for the value color.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: color == null
              ? AppTextStyles.statNumber
              : AppTextStyles.statNumber.copyWith(color: color),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}
