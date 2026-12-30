/// A unit, described by how to convert it to and from its category's base unit.
class Unit {
  const Unit(this.name, this.symbol, {required this.toBase, this.offset = 0});

  final String name;
  final String symbol;

  /// base = (value + offset) * toBase
  final double toBase;
  final double offset;
}

enum UnitCategory {
  // Base unit: metre.
  length('Length', [
    Unit('Metre', 'm', toBase: 1),
    Unit('Centimetre', 'cm', toBase: 0.01),
    Unit('Kilometre', 'km', toBase: 1000),
    Unit('Foot', 'ft', toBase: 0.3048),
  ]),
  // Base unit: kilogram.
  weight('Weight', [
    Unit('Kilogram', 'kg', toBase: 1),
    Unit('Gram', 'g', toBase: 0.001),
    Unit('Pound', 'lb', toBase: 0.45359237),
  ]),
  // Base unit: degree Celsius.
  temperature('Temp', [
    Unit('Celsius', '°C', toBase: 1),
    Unit('Fahrenheit', '°F', toBase: 5 / 9, offset: -32),
    Unit('Kelvin', 'K', toBase: 1, offset: -273.15),
  ]);

  const UnitCategory(this.label, this.units);

  final String label;
  final List<Unit> units;
}
