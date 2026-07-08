import 'package:flutter/material.dart';
import '../models/student.dart';

class StudentProvider extends ChangeNotifier {
  final List<Student> _students = [
    Student(
      id: '1',
      name: 'Sarah Jenkins',
      nim: '2024091201',
      major: 'Software Engineering',
      email: 'sarah.jenkins@university.edu',
      phone: '+62 812-3456-1001',
      semester: '5th (Junior)',
      gpa: 3.75,
      birthDate: '14 Mar 2003',
      gender: 'Perempuan',
    ),
    Student(
      id: '2',
      name: 'Marcus Thorne',
      nim: '2024091202',
      major: 'Global Economics',
      email: 'marcus.thorne@university.edu',
      phone: '+62 812-3456-1002',
      semester: '7th (Senior)',
      gpa: 3.42,
      birthDate: '02 Jul 2002',
      gender: 'Laki-laki',
    ),
    Student(
      id: '3',
      name: 'Elena Rodriguez',
      nim: '2024091203',
      major: 'Digital Media Design',
      email: 'elena.rodriguez@university.edu',
      phone: '+62 812-3456-1003',
      semester: '3rd (Sophomore)',
      gpa: 3.9,
      birthDate: '21 Nov 2003',
      gender: 'Perempuan',
    ),
    Student(
      id: '4',
      name: 'David Chen',
      nim: '2024091204',
      major: 'Biotechnology',
      email: 'david.chen@university.edu',
      phone: '+62 812-3456-1004',
      semester: '6th (Junior)',
      gpa: 3.88,
      birthDate: '12 Oct 2002',
      gender: 'Laki-laki',
    ),
  ];

  String _query = '';
  String _majorFilter = 'All Students';

  List<Student> get all => List.unmodifiable(_students);

  List<Student> get filtered {
    return _students.where((s) {
      final matchesQuery = _query.isEmpty ||
          s.name.toLowerCase().contains(_query.toLowerCase()) ||
          s.nim.contains(_query);
      final matchesFilter = _majorFilter == 'All Students' ||
          s.major.toLowerCase().contains(_majorFilter.toLowerCase());
      return matchesQuery && matchesFilter;
    }).toList();
  }

  String get query => _query;
  String get majorFilter => _majorFilter;

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setMajorFilter(String value) {
    _majorFilter = value;
    notifyListeners();
  }

  void addStudent(Student student) {
    _students.insert(0, student);
    notifyListeners();
  }

  void deleteStudent(String id) {
    _students.removeWhere((s) => s.id == id);
    notifyListeners();
  }

  void updateStudent(Student updated) {
    final index = _students.indexWhere((s) => s.id == updated.id);
    if (index != -1) {
      _students[index] = updated;
      notifyListeners();
    }
  }
}
