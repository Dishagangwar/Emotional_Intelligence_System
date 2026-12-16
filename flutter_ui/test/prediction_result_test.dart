import 'package:emotional_ui/models/prediction_result.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('low confidence counts as uncertain even without the flag', () {
    final result = PredictionResult.fromCsvMap({
      'confidence': '0.41',
      'uncertain_flag': '0',
    });
    expect(result.isUncertain, isTrue);
  });

  test('unreadable numbers fall back to safe values', () {
    final result = PredictionResult.fromCsvMap({
      'id': 'x',
      'predicted_intensity': '',
      'confidence': 'n/a',
    });
    expect(result.id, 0);
    expect(result.predictedIntensity, 1);
    expect(result.confidence, 0.5);
  });
}
