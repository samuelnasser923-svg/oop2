import 'dart:math';

import 'geometric_object.dart';

/// A triangle that inherits from [GeometricObject].
class Triangle extends GeometricObject {
  double side1;
  double side2;
  double side3;

  /// Creates a triangle with default sides (1.0) and default object values.
  ///
  /// The constructor also accepts the three sides (and optionally the color
  /// and filled values).
  Triangle([
    this.side1 = 1.0,
    this.side2 = 1.0,
    this.side3 = 1.0,
    String color = 'white',
    bool filled = false,
  ]) : super(color, filled);

  /// Returns the area of the triangle using Heron's formula.
  double getArea() {
    final s = getPerimeter() / 2;
    return sqrt(s * (s - side1) * (s - side2) * (s - side3));
  }

  /// Returns the perimeter of the triangle.
  double getPerimeter() => side1 + side2 + side3;

  @override
  String toString() =>
      'Triangle: side1 = $side1, side2 = $side2, side3 = $side3';
}
