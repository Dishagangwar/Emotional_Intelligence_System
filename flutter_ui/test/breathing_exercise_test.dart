import 'package:emotional_ui/screens/practice/breathing_exercise.dart';
import 'package:emotional_ui/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('reports completion after the target rounds', (tester) async {
    var completed = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: SingleChildScrollView(
            child: BreathingExercise(
              targetRounds: 1,
              onComplete: () => completed++,
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Begin'));
    // One round is four phases of four seconds.
    await tester.pump(const Duration(seconds: 16));
    expect(completed, 1);
    expect(find.text('Nicely done'), findsOneWidget);

    // Breathing carries on without firing the callback again.
    await tester.pump(const Duration(seconds: 16));
    expect(completed, 1);

    // Leave nothing running.
    await tester.tap(find.byTooltip('Restart'));
    await tester.pumpAndSettle();
  });

  testWidgets('restart returns to the start screen', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const Scaffold(
          body: SingleChildScrollView(child: BreathingExercise()),
        ),
      ),
    );
    await tester.tap(find.text('Begin'));
    await tester.pump(const Duration(seconds: 5));
    expect(find.text('Hold'), findsWidgets);

    await tester.tap(find.byTooltip('Restart'));
    await tester.pumpAndSettle();
    expect(find.text('Find a comfortable seat'), findsOneWidget);
  });
}
