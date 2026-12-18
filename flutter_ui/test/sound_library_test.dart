import 'package:emotional_ui/screens/practice/sound_library.dart';
import 'package:emotional_ui/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('says playback is not available yet', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const Scaffold(
          body: SingleChildScrollView(child: SoundLibrary()),
        ),
      ),
    );
    expect(find.text('Playback coming soon'), findsOneWidget);
    expect(find.text('Soon'), findsNWidgets(4));
    expect(find.byIcon(Icons.play_arrow_rounded), findsNothing);
  });
}
