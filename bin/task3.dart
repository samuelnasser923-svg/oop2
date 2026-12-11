import 'package:oop_2/task3_shapes/rectangle.dart';
import 'package:oop_2/task3_shapes/shape.dart';
import 'package:oop_2/task3_shapes/triangle.dart';

void main() {
  final shapes = <Shape>[
    Rectangle(4, 5, 'blue'),
    Triangle(6, 3, 'red'),
  ];

  // Polymorphism: the loop only knows the Shape interface.
  for (final shape in shapes) {
    print('${shape.toString()} -> area = ${shape.getArea()}');
  }
}
