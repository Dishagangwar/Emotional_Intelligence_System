import 'package:emotional_ui/models/prediction_result.dart';
import 'package:emotional_ui/models/reflection_input.dart';
import 'package:emotional_ui/services/intelligence_engine.dart';
import 'package:flutter_test/flutter_test.dart';

PredictionResult predict(String text) =>
    IntelligenceEngine.predict(ReflectionInput(journalText: text));

void main() {
  group('keyword matching', () {
    test('ignores keywords buried inside other words', () {
      // "ok" hides in "looked" and "spoke"; "still" hides in "distilled".
      final buried = predict('I looked around, spoke and distilled water');
      final none = predict('I walked around, sat and boiled some water');
      expect(buried.stateProbabilities, none.stateProbabilities);
    });

    test('still matches common word endings', () {
      final result = predict('I felt focused and concentrated on my tasks');
      expect(result.predictedState, 'focused');
    });
  });

  group('decision rules', () {
    test('low energy with a mild reading suggests rest', () {
      final result = IntelligenceEngine.predict(
        const ReflectionInput(journalText: 'ok normal day', energyLevel: 1),
      );
      expect(result.whatToDo, 'rest');
    });

    test('very short entries are flagged as uncertain', () {
      expect(predict('idk').isUncertain, isTrue);
    });

    test('probabilities cover six states and sum to one', () {
      final probabilities = predict('a mixed sort of day').stateProbabilities;
      expect(probabilities, hasLength(6));
      expect(probabilities.values.reduce((a, b) => a + b), closeTo(1, 1e-9));
    });
  });

  test('the support message is stable for the same reading', () {
    final messages = {
      for (var i = 0; i < 20; i++)
        predict('too much pressure, everything piled up').supportMessage,
    };
    expect(messages, hasLength(1));
  });

  test('support messages never start a sentence in lower case', () {
    for (var stress = 1; stress <= 5; stress++) {
      for (var energy = 1; energy <= 5; energy++) {
        final message = IntelligenceEngine.predict(
          ReflectionInput(
            journalText: 'racing thoughts',
            stressLevel: stress,
            energyLevel: energy,
          ),
        ).supportMessage;
        expect(message, isNot(matches(RegExp(r'[.!?] [a-z]'))));
      }
    }
  });
}
