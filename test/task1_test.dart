import 'package:oop_2/task1_geometric_object/geometric_object.dart';
import 'package:oop_2/task1_geometric_object/rectangle.dart';
import 'package:oop_2/task1_geometric_object/triangle.dart';
import 'package:test/test.dart';

void main() {
  group('GeometricObject', () {
    test('has the default color and filled values', () {
      final object = GeometricObject();
      expect(object.color, 'white');
      expect(object.filled, isFalse);
    });

    test('accepts color and filled values', () {
      final object = GeometricObject('red', true);
      expect(object.color, 'red');
      expect(object.filled, isTrue);
      expect(object.toString(), contains('red'));
    });
  });

  group('Triangle', () {
    test('has default sides of 1.0', () {
      final triangle = Triangle();
      expect(triangle.side1, 1.0);
      expect(triangle.side2, 1.0);
      expect(triangle.side3, 1.0);
      expect(
        triangle.toString(),
        'Triangle: side1 = 1.0, side2 = 1.0, side3 = 1.0',
      );
    });

    test('calculates area and perimeter', () {
      final triangle = Triangle(3, 4, 5);
      expect(triangle.getArea(), closeTo(6, 0.0001));
      expect(triangle.getPerimeter(), 12);
      expect(
        triangle.toString(),
        'Triangle: side1 = 3.0, side2 = 4.0, side3 = 5.0',
      );
    });

    test('inherits color and filled values', () {
      final triangle = Triangle(3, 4, 5, 'green', true);
      expect(triangle.color, 'green');
      expect(triangle.filled, isTrue);
    });
  });

  group('Rectangle', () {
    test('has default width and height of 1.0', () {
      final rectangle = Rectangle();
      expect(rectangle.width, 1.0);
      expect(rectangle.height, 1.0);
      expect(rectangle.toString(), 'Rectangle: height = 1.0, width = 1.0');
    });

    test('calculates area and perimeter', () {
      final rectangle = Rectangle(4, 5);
      expect(rectangle.getArea(), 20);
      expect(rectangle.getPerimeter(), 18);
      expect(rectangle.toString(), 'Rectangle: height = 5.0, width = 4.0');
    });

    test('accepts width, height, color and filled values', () {
      final rectangle = Rectangle(2.5, 3.5, 'black', true);
      expect(rectangle.width, 2.5);
      expect(rectangle.height, 3.5);
      expect(rectangle.color, 'black');
      expect(rectangle.filled, isTrue);
    });
  });
}
