import 'shape.dart';

/// Rectangle shape with integer length and width.
class Rectangle extends Shape {
  final int length;
  final int width;

  Rectangle(this.length, this.width, [String color = 'white']) : super(color);

  @override
  double getArea() => (length * width).toDouble();

  @override
  String toString() =>
      'Rectangle: length = $length, width = $width, color = $color';
}
