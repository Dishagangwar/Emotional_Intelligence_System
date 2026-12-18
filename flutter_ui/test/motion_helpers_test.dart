import 'package:emotional_ui/theme/emo_tokens.dart';
import 'package:emotional_ui/widgets/ui/motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<Duration> durationUnder(
  WidgetTester tester, {
  required bool reduceMotion,
}) async {
  late Duration result;
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(disableAnimations: reduceMotion),
      child: Builder(
        builder: (context) {
          result = emoDuration(context, EmoMotion.medium);
          return const SizedBox();
        },
      ),
    ),
  );
  return result;
}

void main() {
  testWidgets('keeps the duration by default', (tester) async {
    expect(await durationUnder(tester, reduceMotion: false), EmoMotion.medium);
  });

  testWidgets('drops to zero with reduce motion', (tester) async {
    expect(await durationUnder(tester, reduceMotion: true), Duration.zero);
  });
}
