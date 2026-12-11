import 'person.dart';

/// A teacher who can add and remove courses.
class Teacher extends Person {
  int numCourses;
  List<String> courses;

  Teacher(super.name, super.address)
      : numCourses = 0,
        courses = <String>[];

  /// Adds [course] and returns `true`.
  ///
  /// Returns `false` when the course already exists.
  bool addCourse(String course) {
    if (courses.contains(course)) return false;
    courses.add(course);
    numCourses = courses.length;
    return true;
  }

  /// Removes [course] and returns `true`.
  ///
  /// Returns `false` when the course does not exist.
  bool removeCourse(String course) {
    if (!courses.contains(course)) return false;
    courses.remove(course);
    numCourses = courses.length;
    return true;
  }

  @override
  String toString() => 'Teacher: ${super.toString()}';
}
