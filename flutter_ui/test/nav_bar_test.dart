import 'package:emotional_ui/theme/app_theme.dart';
import 'package:emotional_ui/widgets/ui/ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const items = [
  EmoNavItem(icon: Icons.edit, activeIcon: Icons.edit, label: 'One'),
  EmoNavItem(icon: Icons.star, activeIcon: Icons.star, label: 'Two'),
];

void main() {
  testWidgets('reports taps and moves the indicator', (tester) async {
    var index = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: StatefulBuilder(
          builder: (context, setState) => Scaffold(
            bottomNavigationBar: EmoNavBar(
              items: items,
              index: index,
              onChanged: (i) => setState(() => index = i),
            ),
          ),
        ),
      ),
    );
    Alignment alignment() =>
        tester.widget<AnimatedAlign>(find.byType(AnimatedAlign)).alignment
            as Alignment;
    expect(alignment().x, -1);

    await tester.tap(find.text('Two'));
    await tester.pumpAndSettle();
    expect(index, 1);
    expect(alignment().x, 1);
  });
}
