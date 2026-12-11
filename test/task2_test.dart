import 'package:oop_2/task2_person/person.dart';
import 'package:oop_2/task2_person/student.dart';
import 'package:oop_2/task2_person/teacher.dart';
import 'package:test/test.dart';

void main() {
  group('Person', () {
    test('formats its description', () {
      final person = Person('Aly', 'Cairo');
      expect(person.toString(), 'Aly(Cairo)');
    });
  });

  group('Student', () {
    test('starts with no courses and no grades', () {
      final student = Student('Aly', 'Cairo');
      expect(student.numCourses, 0);
      expect(student.courses, isEmpty);
      expect(student.grades, isEmpty);
      expect(student.getAverageGrades(), 0);
    });

    test('adds course grades and calculates the average', () {
      final student = Student('Aly', 'Cairo');
      student.addCourseGrade('Math', 90);
      student.addCourseGrade('Physics', 80);

      expect(student.numCourses, 2);
      expect(student.courses, ['Math', 'Physics']);
      expect(student.grades, [90, 80]);
      expect(student.getAverageGrades(), 85);
    });

    test('prints every course with its grade', () {
      final student = Student('Aly', 'Cairo')
        ..addCourseGrade('Math', 90)
        ..addCourseGrade('Physics', 80);

      expect(
        student.printGrades,
        prints('Math: 90\nPhysics: 80\n'),
      );
    });

    test('includes the person description in toString', () {
      final student = Student('Aly', 'Cairo');
      expect(student.toString(), 'Student: Aly(Cairo)');
    });
  });

  group('Teacher', () {
    test('adds a new course only once', () {
      final teacher = Teacher('Mona', 'Alexandria');

      expect(teacher.addCourse('Math'), isTrue);
      expect(teacher.addCourse('Math'), isFalse);
      expect(teacher.numCourses, 1);
      expect(teacher.courses, ['Math']);
    });

    test('removes an existing course only', () {
      final teacher = Teacher('Mona', 'Alexandria')
        ..addCourse('Math')
        ..addCourse('Physics');

      expect(teacher.removeCourse('Chemistry'), isFalse);
      expect(teacher.removeCourse('Math'), isTrue);
      expect(teacher.numCourses, 1);
      expect(teacher.courses, ['Physics']);
    });

    test('includes the person description in toString', () {
      final teacher = Teacher('Mona', 'Alexandria');
      expect(teacher.toString(), 'Teacher: Mona(Alexandria)');
    });
  });
}
