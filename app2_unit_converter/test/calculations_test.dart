import 'package:app2_unit_converter/models/course.dart';
import 'package:app2_unit_converter/models/unit_category.dart';
import 'package:app2_unit_converter/utils/gpa.dart';
import 'package:app2_unit_converter/utils/unit_conversion.dart';
import 'package:app2_unit_converter/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

Unit unit(String symbol) => UnitCategory.values
    .expand((category) => category.units)
    .firstWhere((unit) => unit.symbol == symbol);

void main() {
  group('convertUnit', () {
    final cases = [
      (1.0, 'm', 'cm', 100.0),
      (1.0, 'ft', 'm', 0.3048),
      (1.0, 'kg', 'lb', 2.20462),
      (100.0, '°C', '°F', 212.0),
      (-40.0, '°F', '°C', -40.0),
      (0.0, '°C', 'K', 273.15),
    ];
    for (final (value, from, to, expected) in cases) {
      test('$value $from to $to', () {
        expect(
          convertUnit(value, unit(from), unit(to)),
          closeTo(expected, 0.0001),
        );
      });
    }
  });

  test('formatNumber trims zeros but keeps whole numbers', () {
    expect(formatNumber(100), '100');
    expect(formatNumber(2.5), '2.5');
    expect(formatNumber(0), '0');
    expect(formatNumber(0.00001), '1.0000e-5');
  });

  group('calculateGpa', () {
    test('is 0 with no courses', () => expect(calculateGpa([]), 0));

    test('weights grades by credit units', () {
      const courses = [
        Course(code: 'CSC 307', units: 3, grade: Grade.a),
        Course(code: 'MTH 301', units: 2, grade: Grade.c),
      ];
      // (3 * 5 + 2 * 3) / 5
      expect(calculateGpa(courses), closeTo(4.2, 0.0001));
    });
  });

  group('validators', () {
    test('measurement', () {
      const length = UnitCategory.length;
      expect(validateMeasurement('', length), isNotNull);
      expect(validateMeasurement('abc', length), isNotNull);
      expect(validateMeasurement('Infinity', length), isNotNull);
      expect(validateMeasurement('-1', length), isNotNull);
      expect(validateMeasurement('-1', UnitCategory.temperature), isNull);
      expect(validateMeasurement('2.5', length), isNull);
    });

    test('credit units', () {
      for (final bad in ['', 'x', '-3', '0', '2.5', '11']) {
        expect(validateCreditUnits(bad), isNotNull, reason: bad);
      }
      expect(validateCreditUnits('3'), isNull);
    });
  });
}
