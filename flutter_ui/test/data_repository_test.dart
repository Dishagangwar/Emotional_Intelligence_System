import 'package:emotional_ui/services/data_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads the bundled predictions', () async {
    final predictions = await DataRepository.loadAllPredictions();
    expect(predictions, isNotEmpty);
    expect(predictions.map((p) => p.id).toSet().length, predictions.length);
  });

  test('loads the bundled test inputs', () async {
    final inputs = await DataRepository.loadAllTestInputs();
    expect(inputs, isNotEmpty);
    expect(inputs.first.journalText, isNotEmpty);
  });
}
