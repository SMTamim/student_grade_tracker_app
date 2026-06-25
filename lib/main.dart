import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/grade_tracker_provider.dart';
import 'screens/add_subject_screen.dart';
import 'screens/subject_list_screen.dart';
import 'screens/summary_screen.dart';
import 'themes/app_theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider<GradeTrackerProvider>(
      create: (_) => GradeTrackerProvider(),
      child: const GradeTrackerApp(),
    ),
  );
}

class GradeTrackerApp extends StatelessWidget {
  const GradeTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GradeTrackerProvider>(
      builder: (BuildContext context, GradeTrackerProvider tracker, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Student Grade Tracker',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: tracker.themeMode,
          home: const GradeTrackerHome(),
        );
      },
    );
  }
}

class GradeTrackerHome extends StatelessWidget {
  const GradeTrackerHome({super.key});

  static const List<Widget> _screens = <Widget>[
    AddSubjectScreen(),
    SubjectListScreen(),
    SummaryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Consumer<GradeTrackerProvider>(
      builder: (BuildContext context, GradeTrackerProvider tracker, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Grade Tracker'),
            actions: <Widget>[
              IconButton(
                tooltip: tracker.isDarkMode ? 'Light theme' : 'Dark theme',
                onPressed: tracker.toggleTheme,
                icon: Icon(
                  tracker.isDarkMode
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                ),
              ),
            ],
          ),
          body: IndexedStack(
            index: tracker.selectedIndex,
            children: _screens,
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: tracker.selectedIndex,
            onTap: tracker.changeTab,
            selectedLabelStyle: theme.textTheme.labelMedium,
            unselectedLabelStyle: theme.textTheme.labelMedium,
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.add_box_outlined),
                label: 'Add',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.list_alt_outlined),
                label: 'Subjects',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.summarize_outlined),
                label: 'Summary',
              ),
            ],
          ),
        );
      },
    );
  }
}
