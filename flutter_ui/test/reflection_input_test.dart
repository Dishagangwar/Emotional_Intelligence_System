import 'package:emotional_ui/models/reflection_input.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('copyWith changes only the named fields', () {
    const base = ReflectionInput(journalText: 'hello', stressLevel: 2);
    final copy = base.copyWith(energyLevel: 5);
    expect(copy.energyLevel, 5);
    expect(copy.stressLevel, 2);
    expect(copy.journalText, 'hello');
  });

  test('fromCsvMap reads values and falls back on bad numbers', () {
    final input = ReflectionInput.fromCsvMap({
      'id': '7',
      'journal_text': 'slept badly',
      'sleep_hours': '5.5',
      'stress_level': 'high',
    });
    expect(input.id, 7);
    expect(input.sleepHours, 5.5);
    expect(input.stressLevel, 3);
  });
}
