import 'package:emotional_ui/services/support_message.dart';
import 'package:flutter_test/flutter_test.dart';

String message(String state, int intensity, String action) =>
    supportMessage(state: state, intensity: intensity, action: action);

void main() {
  test('is deterministic for the same reading', () {
    expect(message('calm', 3, 'deep_work'), message('calm', 3, 'deep_work'));
  });

  test('high intensity names the state and the action', () {
    final m = message('overwhelmed', 5, 'box_breathing');
    expect(m, contains('overwhelmed'));
    expect(m, contains('box breathing'));
  });

  test('low intensity stays reassuring and skips the action', () {
    final m = message('neutral', 1, 'light_planning');
    expect(m, isNot(contains('light planning')));
  });

  test('actions read as phrases', () {
    expect(message('restless', 4, 'grounding'), contains('a grounding'));
    expect(message('focused', 4, 'deep_work'), contains('a deep work'));
    expect(message('restless', 3, 'movement'), contains('some movement'));
  });
}
