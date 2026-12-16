import 'package:emotional_ui/widgets/ui/motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget host(int index) => MaterialApp(
  home: TabTransition(index: index, child: const Text('tab')),
);

double opacityOf(WidgetTester tester) => tester
    .widget<FadeTransition>(
      find
          .ancestor(of: find.text('tab'), matching: find.byType(FadeTransition))
          .first,
    )
    .opacity
    .value;

void main() {
  testWidgets('replays only when the index changes', (tester) async {
    await tester.pumpWidget(host(0));
    expect(opacityOf(tester), 1);

    await tester.pumpWidget(host(1));
    expect(opacityOf(tester), 0);

    await tester.pumpAndSettle();
    expect(opacityOf(tester), 1);
  });
}
