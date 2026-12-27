import '../models/unit_category.dart';

/// Converts [value] by going through the category's base unit.
double convertUnit(double value, Unit from, Unit to) {
  final base = (value + from.offset) * from.toBase;
  return base / to.toBase - to.offset;
}

/// Rounds to at most 4 decimal places and drops trailing zeros.
/// Very large or very small results use scientific notation.
String formatNumber(double value) {
  final size = value.abs();
  if (size != 0 && (size >= 1e12 || size < 0.0001)) {
    return value.toStringAsExponential(4);
  }
  final text = value
      .toStringAsFixed(4)
      .replaceFirst(RegExp(r'0+$'), '')
      .replaceFirst(RegExp(r'\.$'), '');
  return text == '-0' ? '0' : text;
}import '../models/unit_category.dart';

/// Converts [value] by going through the category's base unit.
double convertUnit(double value, Unit from, Unit to) {
  final base = (value + from.offset) * from.toBase;
  return base / to.toBase - to.offset;
}

/// Rounds to at most 4 decimal places and drops trailing zeros.
/// Very large or very small results use scientific notation.
String formatNumber(double value) {
  final size = value.abs();
  if (size != 0 && (size >= 1e12 || size < 0.0001)) {
    return value.toStringAsExponential(4);
  }
  final text = value
      .toStringAsFixed(4)
      .replaceFirst(RegExp(r'0+$'), '')
      .replaceFirst(RegExp(r'\.$'), '');
  return text == '-0' ? '0' : text;
}