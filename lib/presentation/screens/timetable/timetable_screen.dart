// File: lib/presentation/screens/timetable/timetable_screen.dart
import 'package:flutter/material.dart';
import 'package:useful_app/presentation/screens/main_layout/main_layout.dart';

class TimetableScreen extends StatelessWidget {
  const TimetableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      currentIndex: 1,
      child: Center(
        child: Text(
          'Timetable Content Go Here',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
