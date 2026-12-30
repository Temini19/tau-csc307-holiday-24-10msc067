import '../models/unit_category.dart';

String? validateMeasurement(String? input, UnitCategory category) {
  final text = input?.trim() ?? '';
  if (text.isEmpty) return 'Enter a value';
  final value = double.tryParse(text);
  if (value == null || !value.isFinite) return 'Enter a valid number';
  if (category != UnitCategory.temperature && value < 0) {
    return '${category.label} cannot be negative';
  }
  return null;
}

String? validateCourseCode(String? input) =>
    (input?.trim() ?? '').isEmpty ? 'Enter a course' : null;

String? validateCreditUnits(String? input) {
  final text = input?.trim() ?? '';
  if (text.isEmpty) return 'Enter units';
  final units = int.tryParse(text);
  if (units == null) return 'Whole number only';
  if (units < 1 || units > 10) return 'Use 1 to 10';
  return null;
}
