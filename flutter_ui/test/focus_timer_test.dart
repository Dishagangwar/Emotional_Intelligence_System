import 'package:emotional_ui/screens/practice/focus_timer.dart';
import 'package:emotional_ui/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> pumpTimer(WidgetTester tester) => tester.pumpWidget(
  MaterialApp(
    theme: AppTheme.light,
    home: const Scaffold(body: SingleChildScrollView(child: FocusTimer())),
  ),
);

void main() {
  testWidgets('counts down, pauses and resets', (tester) async {
    await pumpTimer(tester);
    expect(find.text('25:00'), findsOneWidget);

    await tester.tap(find.text('Start sprint'));
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('24:57'), findsOneWidget);

    await tester.tap(find.text('Pause'));
    await tester.pump(const Duration(seconds: 5));
    expect(find.text('24:57'), findsOneWidget);

    await tester.tap(find.byTooltip('Reset timer'));
    await tester.pumpAndSettle();
    expect(find.text('25:00'), findsOneWidget);
  });

  testWidgets('a preset changes the sprint length', (tester) async {
    await pumpTimer(tester);
    await tester.tap(find.text('45 min'));
    await tester.pumpAndSettle();
    expect(find.text('45:00'), findsOneWidget);
  });
}
