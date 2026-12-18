import 'dart:math' as math;

enum Shape {
  square('1. Cuadrado / Square'),
  triangle('2. Triángulo / Triangle'),
  circle('3. Círculo / Circle'),
  rectangle('4. Rectángulo / Rectangle');

  const Shape(this.label);
  final String label;
}

// ES: La conversión por sí sola admite NaN e infinito; validamos también el dominio.
// EN: Parsing alone accepts NaN and infinity; validate the domain too.
double? parsePositive(String text) {
  final value = double.tryParse(text.trim());
  return value != null && value.isFinite && value > 0 ? value : null;
}

double calculateArea(Shape shape, double first, [double? second]) {
  if (!first.isFinite || first <= 0) throw ArgumentError('Invalid dimension');
  if ((shape == Shape.triangle || shape == Shape.rectangle) &&
      (second == null || !second.isFinite || second <= 0)) {
    throw ArgumentError('Invalid height');
  }
  final area = switch (shape) {
    Shape.square => first * first,
    Shape.triangle => first * second! / 2,
    Shape.circle => math.pi * first * first,
    Shape.rectangle => first * second!,
  };
  if (!area.isFinite || area <= 0) throw ArgumentError('Area out of range');
  return area;
}
