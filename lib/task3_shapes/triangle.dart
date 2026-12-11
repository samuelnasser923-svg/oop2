import 'shape.dart';

/// Triangle shape with integer base and height.
class Triangle extends Shape {
  final int base;
  final int height;

  Triangle(this.base, this.height, [String color = 'white']) : super(color);

  @override
  double getArea() => base * height / 2;

  @override
  String toString() =>
      'Triangle: base = $base, height = $height, color = $color';
}
