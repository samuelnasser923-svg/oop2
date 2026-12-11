import 'package:oop_2/task2_person/student.dart';
import 'package:oop_2/task2_person/teacher.dart';

void main() {
  final student = Student('Aly', 'Cairo');
  student.addCourseGrade('Math', 90);
  student.addCourseGrade('Physics', 75);
  student.addCourseGrade('Programming', 95);

  print(student);
  print('Number of courses: ${student.numCourses}');
  print('Grades:');
  student.printGrades();
  print('Average: ${student.getAverageGrades()}');

  final teacher = Teacher('Mona', 'Alexandria');
  print('');
  print(teacher);
  print('Add Math: ${teacher.addCourse('Math')}');
  print('Add Math again: ${teacher.addCourse('Math')}');
  print('Add Physics: ${teacher.addCourse('Physics')}');
  print('Remove Chemistry: ${teacher.removeCourse('Chemistry')}');
  print('Remove Physics: ${teacher.removeCourse('Physics')}');
  print('Number of courses: ${teacher.numCourses}');
  print('Courses: ${teacher.courses}');
}
