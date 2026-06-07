// File: lib/presentation/screens/calendar/calendar_screen.dart
import 'package:flutter/material.dart';
import 'package:useful_app/presentation/screens/main_layout/main_layout.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      currentIndex: 0,
      child: Center(
        child: Text(
          'Home / Calendar Content Go Here',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
