import 'package:emotional_ui/services/data_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('parseCsvTable', () {
    test('keys each row by the header', () {
      expect(DataRepository.parseCsvTable('id,name\n1,Ada\n2,Lin'), [
        {'id': '1', 'name': 'Ada'},
        {'id': '2', 'name': 'Lin'},
      ]);
    });

    test('skips blank lines and short rows, and handles CRLF', () {
      expect(DataRepository.parseCsvTable('id,name\r\n1,Ada\r\n\r\n2\r\n'), [
        {'id': '1', 'name': 'Ada'},
      ]);
    });

    test('returns nothing for a header-only file', () {
      expect(DataRepository.parseCsvTable('id,name'), isEmpty);
    });
  });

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
