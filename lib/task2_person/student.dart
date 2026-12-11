import 'person.dart';

/// A student who can register courses and receive grades.
class Student extends Person {
  int numCourses;
  List<String> courses;
  List<int> grades;

  Student(super.name, super.address)
      : numCourses = 0,
        courses = <String>[],
        grades = <int>[];

  /// Adds a course with its grade.
  void addCourseGrade(String course, int grade) {
    courses.add(course);
    grades.add(grade);
    numCourses = courses.length;
  }

  /// Prints every course with its grade.
  void printGrades() {
    for (var i = 0; i < courses.length; i++) {
      print('${courses[i]}: ${grades[i]}');
    }
  }

  /// Returns the average of all grades, or 0 when there are no grades.
  double getAverageGrades() {
    if (grades.isEmpty) return 0;
    final total = grades.reduce((a, b) => a + b);
    return total / grades.length;
  }

  @override
  String toString() => 'Student: ${super.toString()}';
}
