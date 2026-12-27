import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Wraps [child] and shows [paywall] instead when the user is not premium.
class PremiumGate extends ConsumerWidget {
  const PremiumGate({required this.child, required this.paywall, super.key});

  final Widget child;
  final Widget paywall;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Temporarily hardcoded; replace with premiumProvider once implemented.
    return paywall;
  }
}
