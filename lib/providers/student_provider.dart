import 'package:flutter/foundation.dart';
import '../models/student.dart';

class StudentProvider with ChangeNotifier {
  final List<Student> _students = [];

  List<Student> get students => _students;

  void addStudent(Student student) {
    _students.add(student);
    notifyListeners();
  }

  void deleteStudent(String id) {
    _students.removeWhere((student) => student.id == id);
    notifyListeners();
  }

  void updateStudent(Student updatedStudent) {
    final index = _students.indexWhere((s) => s.id == updatedStudent.id);
    if (index >= 0) {
      _students[index] = updatedStudent;
      notifyListeners();
    }
  }

  // Add dummy data for initial load/preview if needed
  void loadDummyData() {
    if (_students.isEmpty) {
      _students.addAll([
        Student(
          id: '1',
          firstName: 'John',
          lastName: 'Doe',
          age: 20,
          bloodGroup: 'O+',
          address: '123 Main St, Cityville',
          email: 'john.doe@example.com',
          phoneNumber: '1234567890',
        ),
        Student(
          id: '2',
          firstName: 'Jane',
          middleName: 'Ann',
          lastName: 'Smith',
          age: 22,
          bloodGroup: 'A-',
          address: '456 Oak Dr, Townsville',
          email: 'jane.smith@example.com',
          phoneNumber: '9876543210',
        ),
      ]);
      notifyListeners();
    }
  }
}
