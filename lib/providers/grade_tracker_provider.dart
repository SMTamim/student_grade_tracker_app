import 'package:flutter/material.dart';

import '../models/subject.dart';

class GradeTrackerProvider extends ChangeNotifier {
  final List<Subject> _subjects = <Subject>[];
  ThemeMode _themeMode = ThemeMode.light;
  int _selectedIndex = 0;

  List<Subject> get subjects => List.unmodifiable(_subjects);
  ThemeMode get themeMode => _themeMode;
  int get selectedIndex => _selectedIndex;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  int get totalSubjects => _subjects.length;

  List<Subject> get passingSubjects =>
      _subjects.where((Subject subject) => subject.grade != 'F').toList();

  double get averageMark {
    if (_subjects.isEmpty) {
      return 0;
    }

    final int totalMarks = _subjects
        .map((Subject subject) => subject.mark)
        .reduce((int previous, int current) => previous + current);

    return totalMarks / _subjects.length;
  }

  String get overallGrade {
    final double average = averageMark;

    if (average >= 80) {
      return 'A';
    }
    if (average >= 65) {
      return 'B';
    }
    if (average >= 50) {
      return 'C';
    }
    return 'F';
  }

  void addSubject(String name, int mark) {
    _subjects.add(Subject(name: name, mark: mark));
    notifyListeners();
  }

  void deleteSubject(int index) {
    if (index < 0 || index >= _subjects.length) {
      return;
    }

    _subjects.removeAt(index);
    notifyListeners();
  }

  void changeTab(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void toggleTheme() {
    _themeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}
