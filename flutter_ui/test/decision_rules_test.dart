import 'package:emotional_ui/services/decision_rules.dart';
import 'package:flutter_test/flutter_test.dart';

({String action, String timing}) decide(
  String state,
  int intensity, {
  int energy = 3,
  String time = 'afternoon',
}) => decideAction(
  state: state,
  intensity: intensity,
  energy: energy,
  time: time,
);

void main() {
  group('high intensity', () {
    const cases = {
      'overwhelmed': ('box_breathing', 'now'),
      'restless': ('grounding', 'within_15_min'),
      'focused': ('deep_work', 'now'),
      'calm': ('deep_work', 'within_15_min'),
      'mixed': ('journaling', 'now'),
    };
    for (final entry in cases.entries) {
      test('${entry.key} gets ${entry.value.$1}', () {
        final r = decide(entry.key, 4);
        expect((r.action, r.timing), entry.value);
      });
    }
  });

  test('low energy wins over a moderate reading', () {
    expect(decide('restless', 3, energy: 2).action, 'rest');
  });

  test('high intensity wins over low energy', () {
    expect(decide('overwhelmed', 5, energy: 1).action, 'box_breathing');
  });

  group('moderate readings', () {
    test('neutral plans lightly', () {
      expect(decide('neutral', 1).action, 'light_planning');
    });
    test('restless moves', () {
      expect(decide('restless', 3).action, 'movement');
    });
    test('calm saves deep work for later', () {
      final r = decide('calm', 2);
      expect((r.action, r.timing), ('deep_work', 'later_today'));
    });
  });

  test('an unmatched state at night suggests sound therapy', () {
    final r = decide('mixed', 2, time: 'night');
    expect((r.action, r.timing), ('sound_therapy', 'tonight'));
  });

  test('state names are case-insensitive', () {
    expect(decide('FOCUSED', 4).action, 'deep_work');
  });
}
