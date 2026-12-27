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