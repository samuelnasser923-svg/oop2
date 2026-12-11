import 'package:oop_2/task1_geometric_object/geometric_object.dart';
import 'package:oop_2/task1_geometric_object/rectangle.dart';
import 'package:oop_2/task1_geometric_object/triangle.dart';

void main() {
  final defaultObject = GeometricObject();
  print(defaultObject);

  final triangle = Triangle(3, 4, 5);
  print('');
  print(triangle);
  print('Area: ${triangle.getArea()}');
  print('Perimeter: ${triangle.getPerimeter()}');

  final rectangle = Rectangle(4, 5, 'blue', true);
  print('');
  print(rectangle);
  print('Area: ${rectangle.getArea()}');
  print('Perimeter: ${rectangle.getPerimeter()}');
}
