import 'package:emotional_ui/services/data_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('parseCsvLine', () {
    test('splits on commas', () {
      expect(DataRepository.parseCsvLine('a,b,c'), ['a', 'b', 'c']);
    });

    test('keeps commas inside quotes', () {
      expect(DataRepository.parseCsvLine('1,"hello, world",3'), [
        '1',
        'hello, world',
        '3',
      ]);
    });

    test('reads a doubled quote as one literal quote', () {
      expect(DataRepository.parseCsvLine('1,"she said ""hi""",3'), [
        '1',
        'she said "hi"',
        '3',
      ]);
    });

    test('keeps empty fields', () {
      expect(DataRepository.parseCsvLine('a,,c,'), ['a', '', 'c', '']);
    });
  });
}
