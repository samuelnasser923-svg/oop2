import 'geometric_object.dart';

/// A rectangle that inherits from [GeometricObject].
class Rectangle extends GeometricObject {
  double height;
  double width;

  /// Creates a rectangle with default width/height (1.0) and default object
  /// values.
  ///
  /// The constructor also accepts width, height, color and filled values.
  Rectangle([
    this.width = 1.0,
    this.height = 1.0,
    String color = 'white',
    bool filled = false,
  ]) : super(color, filled);

  /// Returns the area of the rectangle.
  double getArea() => width * height;

  /// Returns the perimeter of the rectangle.
  double getPerimeter() => 2 * (width + height);

  @override
  String toString() => 'Rectangle: height = $height, width = $width';
}
