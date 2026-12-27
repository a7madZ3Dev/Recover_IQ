import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recoveriq/app.dart';

void main() {
  testWidgets('app boots without crashing', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: RecoverIQApp()));
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
