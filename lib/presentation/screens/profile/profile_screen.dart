// File: lib/presentation/profile/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:useful_app/presentation/screens/main_layout/main_layout.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      currentIndex: 4,
      child: Center(
        child: Text(
          'Profile Content Go Here',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
