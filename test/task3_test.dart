import 'package:oop_2/task3_shapes/rectangle.dart';
import 'package:oop_2/task3_shapes/shape.dart';
import 'package:oop_2/task3_shapes/triangle.dart';
import 'package:test/test.dart';

void main() {
  group('Shape polymorphism', () {
    test('subclasses are shapes', () {
      expect(Rectangle(2, 3), isA<Shape>());
      expect(Triangle(2, 3), isA<Shape>());
    });

    test('rectangle calculates its area', () {
      final rectangle = Rectangle(4, 5, 'blue');
      expect(rectangle.getArea(), 20);
      expect(rectangle.color, 'blue');
      expect(
        rectangle.toString(),
        'Rectangle: length = 4, width = 5, color = blue',
      );
    });

    test('triangle calculates its area', () {
      final triangle = Triangle(6, 3, 'red');
      expect(triangle.getArea(), 9);
      expect(triangle.color, 'red');
      expect(
        triangle.toString(),
        'Triangle: base = 6, height = 3, color = red',
      );
    });

    test('areas can be collected through the Shape interface', () {
      final shapes = <Shape>[
        Rectangle(2, 3),
        Triangle(4, 5),
      ];

      final totalArea = shapes.fold<double>(0, (sum, shape) {
        return sum + shape.getArea();
      });

      expect(totalArea, 16);
    });
  });
}
