import 'package:emotional_ui/widgets/ui/motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

double opacityOf(WidgetTester tester) => tester
    .widget<Opacity>(
      find.ancestor(of: find.text('hello'), matching: find.byType(Opacity)),
    )
    .opacity;

Widget host({bool reduceMotion = false, int order = 0}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: reduceMotion),
    child: Reveal(order: order, child: const Text('hello')),
  ),
);

void main() {
  testWidgets('fades its child in', (tester) async {
    await tester.pumpWidget(host());
    expect(opacityOf(tester), 0);
    await tester.pumpAndSettle();
    expect(opacityOf(tester), 1);
  });

  testWidgets('waits its turn in a stagger', (tester) async {
    await tester.pumpWidget(host(order: 3));
    await tester.pump(const Duration(milliseconds: 100));
    expect(opacityOf(tester), 0);
    await tester.pumpAndSettle();
    expect(opacityOf(tester), 1);
  });

  testWidgets('shows immediately with reduce motion', (tester) async {
    await tester.pumpWidget(host(reduceMotion: true));
    expect(opacityOf(tester), 1);
  });
}
