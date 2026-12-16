import 'package:emotional_ui/screens/practice/grounding_exercise.dart';
import 'package:emotional_ui/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('walks through five steps and can restart', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const Scaffold(
          body: SingleChildScrollView(child: GroundingExercise()),
        ),
      ),
    );

    for (var step = 1; step < 5; step++) {
      expect(find.text('Step $step of 5'), findsOneWidget);
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Finish'));
    await tester.pumpAndSettle();
    expect(find.text("You're here, now"), findsOneWidget);

    await tester.tap(find.text('Go again'));
    await tester.pumpAndSettle();
    expect(find.text('Step 1 of 5'), findsOneWidget);
  });
}
