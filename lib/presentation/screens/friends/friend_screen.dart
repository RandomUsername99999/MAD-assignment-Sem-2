// File: lib/presentation/screens/friends/friend_screen.dart
import 'package:flutter/material.dart';
import 'package:useful_app/presentation/screens/main_layout/main_layout.dart';

class FriendScreen extends StatelessWidget {
  const FriendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      currentIndex: 2,
      child: Center(
        child: Text(
          'Friends / Chat Content Go Here',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
