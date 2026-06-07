// File: lib/presentation/auth_gate.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:useful_app/presentation/screens/auth/login_screen.dart';
import 'package:useful_app/presentation/screens/calendar/calendar_screen.dart'; // Point to your primary screen
import 'package:useful_app/providers/controllers/auth_controller.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);

    return authState.when(
      data: (profile) {
        if (profile != null) {
          // Changed from MyHomeScreen() to your initial layout container screen
          return const CalendarScreen();
        }
        return const LoginScreen();
      },
      loading: () {
        if (authState.hasValue) {
          return const LoginScreen();
        }
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      },
      error: (error, stackTrace) =>
          Scaffold(body: Center(child: Text('An error occurred: $error'))),
    );
  }
}
