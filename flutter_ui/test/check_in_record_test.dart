import 'package:emotional_ui/models/check_in_record.dart';
import 'package:emotional_ui/models/reflection_input.dart';
import 'package:emotional_ui/services/intelligence_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a saved row reads back with the same values', () {
    const input = ReflectionInput(
      journalText: 'calm and settled',
      sleepHours: 8,
      energyLevel: 4,
      stressLevel: 2,
    );
    final result = IntelligenceEngine.predict(input);
    final record = CheckInRecord.fromRow({
      ...CheckInRecord.toInsertRow(input, result),
      'id': 'abc',
      'created_at': '2026-01-02T03:04:05Z',
    });

    expect(record.id, 'abc');
    expect(record.input.journalText, input.journalText);
    expect(record.input.sleepHours, 8);
    expect(record.result.predictedState, result.predictedState);
    expect(record.result.stateProbabilities, result.stateProbabilities);
  });

  test('missing columns fall back to defaults', () {
    final record = CheckInRecord.fromRow({'id': 1});
    expect(record.input.sleepHours, 7);
    expect(record.result.predictedState, 'neutral');
  });
}
