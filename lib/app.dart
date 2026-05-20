import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/study/screens/study_screen.dart';
import 'features/library/screens/library_screen.dart';
import 'features/progress/screens/progress_screen.dart';
import 'features/profile/screens/profile_screen.dart';

class LingoFlashApp extends StatelessWidget {
  const LingoFlashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LingoFlash',
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      home: const _AppShell(),
    );
  }
}

class _AppShell extends StatefulWidget {
  const _AppShell();

  @override
  State<_AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<_AppShell> {
  int _currentIndex = 0;

  static const _screens = [
    StudyScreen(),
    LibraryScreen(),
    ProgressScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.school_outlined), label: 'Study'),
          BottomNavigationBarItem(
              icon: Icon(Icons.library_books_outlined), label: 'Library'),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart_outlined), label: 'Progress'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
