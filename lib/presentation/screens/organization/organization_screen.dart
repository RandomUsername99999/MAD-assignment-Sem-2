// File: lib/presentation/organization/organization_screen.dart
import 'package:flutter/material.dart';
import 'package:useful_app/presentation/screens/main_layout/main_layout.dart';

class OrganizationScreen extends StatelessWidget {
  const OrganizationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      currentIndex: 3,
      child: Center(
        child: Text(
          'Bookings / Org Content Go Here',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
