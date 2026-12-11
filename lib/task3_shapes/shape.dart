/// Abstract superclass that defines the expected behavior of all shapes.
abstract class Shape {
  final String color;

  Shape([this.color = 'white']);

  /// Returns the area of the shape.
  double getArea();

  @override
  String toString();
}
