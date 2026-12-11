# OOP Assignment 2 (Dart)

Solutions for the Route Mobile Development Diploma OOP sheet:

1. `GeometricObject`, `Triangle` (inheritance, Heron's formula), and `Rectangle`.
2. `Person`, `Student`, and `Teacher` (inheritance, course lists, grades).
3. `Shape` abstract superclass with polymorphic `Rectangle` and `Triangle` shapes.

## Project structure

```
oop_2/
  bin/
    task1.dart                  # GeometricObject / Triangle / Rectangle demo
    task2.dart                  # Person / Student / Teacher demo
    task3.dart                  # Shape polymorphism demo
  lib/
    task1_geometric_object/
      geometric_object.dart
      triangle.dart
      rectangle.dart
    task2_person/
      person.dart
      student.dart
      teacher.dart
    task3_shapes/
      shape.dart
      rectangle.dart
      triangle.dart
  test/
    task1_test.dart
    task2_test.dart
    task3_test.dart
  docs/
    task1-output.txt
    task2-output.txt
    task3-output.txt
```

## Requirements coverage

### Task 1 - GeometricObject / Triangle / Rectangle

- `GeometricObject`: `color` (default `white`), `filled` (default `false`),
  default constructor, argument constructor, and `toString()`.
- `Triangle`: sides default to `1.0`, no-argument and argument constructors,
  `getArea()` (Heron's formula), `getPerimeter()`, and the required
  `Triangle: side1 = $side1, side2 = $side2, side3 = $side3` format.
- `Rectangle`: width/height default to `1.0`, no-argument and argument
  constructors, `getArea()`, `getPerimeter()`, and the required
  `Rectangle: height = $height, width = $width` format.

### Task 2 - Person / Student / Teacher

- `Person` stores `name` and `address` and formats as `name(address)`.
- `Student` stores `numCourses`, `courses`, and `grades`; supports
  `addCourseGrade`, `printGrades`, and `getAverageGrades`.
- `Teacher` stores `numCourses` and `courses`; `addCourse` returns `false`
  for a duplicate course and `removeCourse` returns `false` for a missing
  course.
- Both subclasses extend `Person` and include its description in `toString`.

### Task 3 - Polymorphism and abstraction

- `Shape` is an abstract class containing `color`, abstract `getArea()`, and
  abstract `toString()`.
- `Rectangle` (`length`, `width`) and `Triangle` (`base`, `height`) implement
  `getArea()`.
- `bin/task3.dart` loops over a `List<Shape>` and calls `getArea()` without
  knowing the concrete types.

## Run

```bash
dart pub get
dart run bin/task1.dart
dart run bin/task2.dart
dart run bin/task3.dart
```

## Test

```bash
dart test
```

All 20 tests pass.

## Sample outputs

`docs/task1-output.txt`:

```
GeometricObject: color = white, filled = false

Triangle: side1 = 3.0, side2 = 4.0, side3 = 5.0
Area: 6.0
Perimeter: 12.0

Rectangle: height = 5.0, width = 4.0
Area: 20.0
Perimeter: 18.0
```

`docs/task3-output.txt`:

```
Rectangle: length = 4, width = 5, color = blue -> area = 20.0
Triangle: base = 6, height = 3, color = red -> area = 9.0
```
