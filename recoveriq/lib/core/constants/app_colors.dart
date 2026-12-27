import 'package:flutter/material.dart';

/// Design-token colors for the dark-first RecoverIQ visual language.
abstract final class AppColors {
  // Surfaces (dark theme)

  /// Near-black app background.
  static const background = Color(0xFF0E0F12);

  /// Default card / sheet surface.
  static const surface = Color(0xFF17191E);

  /// Elevated surface (inputs, snackbars, modals).
  static const surfaceElevated = Color(0xFF1F222A);

  /// Hairline borders and dividers.
  static const border = Color(0xFF2A2E38);

  // Brand

  /// Primary brand accent — electric blue.
  static const primary = Color(0xFF4F8CFF);

  /// Dimmed primary for pressed / disabled brand states.
  static const primaryDim = Color(0xFF2E5DBF);

  // Recovery traffic lights

  /// Muscle is ready to train.
  static const recoveryReady = Color(0xFF34D399);

  /// Muscle is still recovering.
  static const recoveryModerate = Color(0xFFFBBF24);

  /// Muscle is fatigued.
  static const recoveryFatigued = Color(0xFFF87171);

  // Text

  /// High-emphasis text.
  static const textPrimary = Color(0xFFF4F5F7);

  /// Medium-emphasis text.
  static const textSecondary = Color(0xFF9CA3AF);

  /// Disabled text and inactive icons.
  static const textDisabled = Color(0xFF4B5563);

  // Semantic

  /// Error state.
  static const error = Color(0xFFEF4444);

  /// Success state.
  static const success = Color(0xFF22C55E);

  // Premium

  /// Premium tier gold accent.
  static const premiumGold = Color(0xFFF5C518);
}
